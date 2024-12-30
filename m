From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Mon, 30 Dec 2024 14:27:14 +0000
Message-ID: <369375.c2565551997@nixpkgs.nixlore.dev>
In-Reply-To: <369375@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#issuecomment-2565551997
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: investigation is no longer relevant, but kept below for posterity

I'm trying to figure out why `/var/lib/rasdaemon/ras-mc_event.db` is missing on `0.8.2` but not `0.8.1`

I've added some debug logs (`systemctl status`, `journalctl -u`, `ls` and `sqlite3 ... .tables`) in the nixos tests

on `0.8.2`:
```
machine: must succeed: systemctl status rasdaemon | tee /dev/stderr
machine # ● rasdaemon.service - the RAS logging daemon
machine #      Loaded: loaded (/etc/systemd/system/rasdaemon.service; enabled; preset: ignored)
machine #      Active: active (running) since Mon 2024-12-30 14:31:01 UTC; 6s ago
machine #  Invocation: 4549b1adef0642e99893c4b9ff8c5c3f
machine #        Docs: man:rasdaemon(1)
machine #    Main PID: 678 (rasdaemon)
machine #          IP: 0B in, 0B out
machine #          IO: 0B read, 0B written
machine #       Tasks: 1 (limit: 1139)
machine #      Memory: 872K (peak: 1.6M)
machine #         CPU: 29ms
machine #      CGroup: /system.slice/rasdaemon.service
machine #              └─678 /nix/store/ls9xjlfbyl3m013jaq44i5vks8c6h7hw-rasdaemon-0.8.2/bin/rasdaemon --foreground --record
machine # 
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:aer_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:non_standard_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:arm_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Family 6 Model 8d CPU: only decoding architectural errors
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event mce:mce_record
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:extlog_mem_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event net:net_dev_xmit_timeout
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event devlink:devlink_health_report
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event block:block_rq_error
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:memory_failure_event
(finished: must succeed: systemctl status rasdaemon | tee /dev/stderr, in 0.04 seconds)
```
```
machine: must succeed: journalctl -u rasdaemon | tee /dev/stderr
machine # Dec 30 14:31:01 machine systemd[1]: Started the RAS logging daemon.
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Improper ROW_CE_ACTION, set to default off
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Row offline choice on Corrected Errors is off
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Improper PAGE_CE_ACTION, set to default soft
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Page offline choice on Corrected Errors is soft
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Improper PAGE_CE_THRESHOLD, set to default 50.
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Improper PAGE_CE_REFRESH_CYCLE, set to default 24h.
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Threshold of memory Corrected Errors is 50 / 24h
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: ras:mc_event event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event ras:mc_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: ras:aer_event event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event ras:aer_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: ras:non_standard_event event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event ras:non_standard_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: ras:arm_event event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event ras:arm_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: [open_sys_file]:open file: /sys/devices/system/cpu/cpu0/online failed
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Cpu fault isolation is disabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Family 6 Model 8d CPU: only decoding architectural errors
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: mce:mce_record event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event mce:mce_record
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: ras:extlog_mem_event event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event ras:extlog_mem_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: net:net_dev_xmit_timeout event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event net:net_dev_xmit_timeout
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: devlink:devlink_health_report event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event devlink:devlink_health_report
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:mc_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: block:block_rq_error event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event block:block_rq_error
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: ras:memory_failure_event event enabled
machine # Dec 30 14:31:01 machine rasdaemon[678]: rasdaemon: Enabled event ras:memory_failure_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:aer_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:non_standard_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:arm_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Family 6 Model 8d CPU: only decoding architectural errors
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event mce:mce_record
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:extlog_mem_event
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event net:net_dev_xmit_timeout
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event devlink:devlink_health_report
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event block:block_rq_error
machine # Dec 30 14:31:01 machine rasdaemon[678]: Enabled event ras:memory_failure_event
(finished: must succeed: journalctl -u rasdaemon | tee /dev/stderr, in 0.04 seconds)
```
```
machine: must succeed: ls -alh /var/lib/rasdaemon/ | tee /dev/stderr
machine # total 8.0K
machine # drwxr-xr-x 2 root root 4.0K Dec 30 14:31 .
machine # drwxr-xr-x 9 root root 4.0K Dec 30 14:31 ..
(finished: must succeed: ls -alh /var/lib/rasdaemon/ | tee /dev/stderr, in 0.02 seconds)
```
```
machine: must succeed: /nix/store/yc39wvfz87i0bl8r6vnhq48n6clbx2pb-sqlite-3.47.0-bin/bin/sqlite3 /var/lib/rasdaemon/ras-mc_event.db '.tables' | tee /dev/stderr
(finished: must succeed: /nix/store/yc39wvfz87i0bl8r6vnhq48n6clbx2pb-sqlite-3.47.0-bin/bin/sqlite3 /var/lib/rasdaemon/ras-mc_event.db '.tables' | tee /dev/stderr, in 0.02 seconds)
```
and on `0.8.1`:
```
machine: must succeed: systemctl status rasdaemon | tee /dev/stderr
machine # ● rasdaemon.service - the RAS logging daemon
machine #      Loaded: loaded (/etc/systemd/system/rasdaemon.service; enabled; preset: ignored)
machine #      Active: active (running) since Mon 2024-12-30 14:32:31 UTC; 6s ago
machine #  Invocation: aeabbfbe719f4dc0a0222b31467c5403
machine #        Docs: man:rasdaemon(1)
machine #    Main PID: 685 (rasdaemon)
machine #          IP: 0B in, 0B out
machine #          IO: 0B read, 528K written
machine #       Tasks: 1 (limit: 1139)
machine #      Memory: 1.2M (peak: 1.6M)
machine #         CPU: 21ms
machine #      CGroup: /system.slice/rasdaemon.service
machine #              └─685 /nix/store/q4yrxhjh2gwrcknwcw1rqvn2kqlc4hb0-rasdaemon-0.8.1/bin/rasdaemon --foreground --record
machine # 
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hip08_oem_type1_event_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hip08_oem_type2_event_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hip08_pcie_local_event_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hisi_common_section_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording yitian_ddr_reg_dump_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
(finished: must succeed: systemctl status rasdaemon | tee /dev/stderr, in 0.05 seconds)
```
```
machine: must succeed: journalctl -u rasdaemon | tee /dev/stderr
machine # Dec 30 14:32:31 machine systemd[1]: Started the RAS logging daemon.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Improper PAGE_CE_ACTION, set to default soft
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Page offline choice on Corrected Errors is soft
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Improper PAGE_CE_THRESHOLD, set to default 50.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Improper PAGE_CE_REFRESH_CYCLE, set to default 24h.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Threshold of memory Corrected Errors is 50 / 24h
machine # Dec 30 14:32:31 machine rasdaemon[685]: ras:mc_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: ras:mc_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event ras:mc_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: ras:aer_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event ras:aer_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: ras:non_standard_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event ras:non_standard_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: ras:arm_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event ras:arm_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event ras:mc_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: [open_sys_file]:open file: /sys/devices/system/cpu/cpu0/online failed
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Cpu fault isolation is disabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Family 6 Model 8d CPU: only decoding architectural errors
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: mce:mce_record event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event mce:mce_record
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: ras:extlog_mem_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event ras:extlog_mem_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: net:net_dev_xmit_timeout event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event net:net_dev_xmit_timeout
machine # Dec 30 14:32:31 machine rasdaemon[685]: ras:aer_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: devlink:devlink_health_report event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event devlink:devlink_health_report
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: block:block_rq_error event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event block:block_rq_error
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: ras:memory_failure_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Enabled event ras:memory_failure_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_poison traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:cxl_poison
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_aer_uncorrectable_error traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:cxl_aer_uncorrectable_error
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_aer_correctable_error traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:cxl_aer_correctable_error
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_overflow traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:cxl_overflow
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_generic_event traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:cxl_generic_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_general_media traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:cxl_general_media
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_dram traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:cxl_dram
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get cxl:cxl_memory_module traces. Perhaps this feature is not supported on your system.
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Can't get traces from cxl:memory_module
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Listening to events for cpus 0 to 0
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event ras:aer_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording mc_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording aer_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: ras:non_standard_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event ras:non_standard_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: ras:arm_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording extlog_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event ras:arm_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: Family 6 Model 8d CPU: only decoding architectural errors
machine # Dec 30 14:32:31 machine rasdaemon[685]: mce:mce_record event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event mce:mce_record
machine # Dec 30 14:32:31 machine rasdaemon[685]: ras:extlog_mem_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event ras:extlog_mem_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording mce_record events
machine # Dec 30 14:32:31 machine rasdaemon[685]: net:net_dev_xmit_timeout event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event net:net_dev_xmit_timeout
machine # Dec 30 14:32:31 machine rasdaemon[685]: devlink:devlink_health_report event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event devlink:devlink_health_report
machine # Dec 30 14:32:31 machine rasdaemon[685]: block:block_rq_error event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event block:block_rq_error
machine # Dec 30 14:32:31 machine rasdaemon[685]: ras:memory_failure_event event enabled
machine # Dec 30 14:32:31 machine rasdaemon[685]: Enabled event ras:memory_failure_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:cxl_poison
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:cxl_aer_uncorrectable_error
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:cxl_aer_correctable_error
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:cxl_overflow
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording non_standard_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:cxl_generic_event
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:cxl_general_media
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:cxl_dram
machine # Dec 30 14:32:31 machine rasdaemon[685]: Can't get traces from cxl:memory_module
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording arm_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording devlink_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording disk_errors events
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording memory_failure_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording cxl_poison_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording cxl_aer_ue_event events
machine # Dec 30 14:32:31 machine rasdaemon[685]: rasdaemon: Recording cxl_aer_ce_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording cxl_overflow_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording cxl_generic_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording cxl_general_media_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording cxl_dram_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording cxl_memory_module_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hip08_oem_type1_event_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hip08_oem_type2_event_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hip08_pcie_local_event_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording hisi_common_section_v2 events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording yitian_ddr_reg_dump_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
machine # Dec 30 14:32:32 machine rasdaemon[685]: rasdaemon: Recording jm_payload0_event events
(finished: must succeed: journalctl -u rasdaemon | tee /dev/stderr, in 0.08 seconds)
```
```
machine: must succeed: ls -alh /var/lib/rasdaemon/ | tee /dev/stderr
machine # total 116K
machine # drwxr-xr-x 2 root root 4.0K Dec 30 14:32 .
machine # drwxr-xr-x 9 root root 4.0K Dec 30 14:32 ..
machine # -rw-r--r-- 1 root root 104K Dec 30 14:32 ras-mc_event.db
(finished: must succeed: ls -alh /var/lib/rasdaemon/ | tee /dev/stderr, in 0.02 seconds)
```
```
machine: must succeed: /nix/store/yc39wvfz87i0bl8r6vnhq48n6clbx2pb-sqlite-3.47.0-bin/bin/sqlite3 /var/lib/rasdaemon/ras-mc_event.db '.tables' | tee /dev/stderr
machine # aer_event                  extlog_event
machine # arm_event                  hip08_oem_type1_event_v2
machine # cxl_aer_ce_event           hip08_oem_type2_event_v2
machine # cxl_aer_ue_event           hip08_pcie_local_event_v2
machine # cxl_dram_event             hisi_common_section_v2
machine # cxl_general_media_event    jm_payload0_event
machine # cxl_generic_event          mc_event
machine # cxl_memory_module_event    mce_record
machine # cxl_overflow_event         memory_failure_event
machine # cxl_poison_event           non_standard_event
machine # devlink_event              yitian_ddr_reg_dump_event
machine # disk_errors
(finished: must succeed: /nix/store/yc39wvfz87i0bl8r6vnhq48n6clbx2pb-sqlite-3.47.0-bin/bin/sqlite3 /var/lib/rasdaemon/ras-mc_event.db '.tables' | tee /dev/stderr, in 0.03 seconds)
```
