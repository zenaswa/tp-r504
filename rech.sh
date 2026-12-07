#!/bin/bash
TODAY=$(daite +%Y%m%d)
debsecan --suite trixie > debsecan_log_$TODAY
nb=$(wc -l < debsecan_log_$TODAY)
nb_hier=$(wc -l < debsecan_log_hier)
if [ "$nb" -gt "$nb_hier" ]; then
	mail -s "debsecan" root
fi
cp desecan_log_$TODAY desecan_log_hier 
