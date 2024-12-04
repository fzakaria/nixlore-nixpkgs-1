From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: the prometheusConfig option isn't null by default
Date: Wed, 04 Dec 2024 15:03:07 +0000
Message-ID: <361778.c2517689340@nixpkgs.nixlore.dev>
In-Reply-To: <361778@nixpkgs.nixlore.dev>
References: <361778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361778#issuecomment-2517689340
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed the new added tests failed on the master branch:
```
$ nix-build --attr nixosTests.victoriametrics.external-promscrape-config
...
victoriametrics # [    5.236756] systemd[1]: Finished Address configuration of eth1.
victoriametrics # [    5.237886] systemd[1]: Starting Networking Setup...
victoriametrics # [    5.246389] dhcpcd[776]: dhcpcd-10.1.0 starting
victoriametrics # [    5.250283] dhcpcd[788]: dev: loaded udev
victoriametrics # [    5.314263] 8021q: 802.1Q VLAN Support v1.8
victoriametrics # [    5.314508] 8021q: adding VLAN 0 to HW filter on device eth1
victoriametrics # [    5.268328] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
victoriametrics # [    5.363203] cfg80211: Loading compiled-in X.509 certificates for regulatory database
victoriametrics # [    5.308887] systemd[1]: Finished Networking Setup.
victoriametrics # [    5.310148] systemd[1]: Starting Extra networking commands....
victoriametrics # [    5.373423] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
victoriametrics # [    5.373759] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
victoriametrics # [    5.374546] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
victoriametrics # [    5.374915] cfg80211: failed to load regulatory.db
victoriametrics # [    5.327053] systemd[1]: Finished Extra networking commands..
victoriametrics # [    5.327414] systemd[1]: Reached target Network.
victoriametrics # [    5.328946] systemd[1]: Starting Permit User Sessions...
victoriametrics # [    5.332129] systemd[1]: Starting VictoriaMetrics time series database...
victoriametrics # [    5.402777] 8021q: adding VLAN 0 to HW filter on device eth0
victoriametrics # [    5.346460] dhcpcd[788]: eth0: waiting for carrier
victoriametrics # [    5.346776] dhcpcd[788]: eth0: carrier acquired
victoriametrics # [    5.351484] dhcpcd[788]: DUID 00:01:00:01:2e:e3:2c:4c:52:54:00:12:34:56
victoriametrics # [    5.351894] dhcpcd[788]: eth0: IAID 00:12:34:56
victoriametrics # [    5.353109] dhcpcd[788]: eth0: adding address fe80::5054:ff:fe12:3456
victoriametrics # [    5.353479] systemd[1]: Finished Permit User Sessions.
victoriametrics # [    5.355776] systemd[1]: Started Getty on tty1.
victoriametrics # [    5.356689] systemd[1]: Reached target Login Prompts.
victoriametrics # [    5.411838] victoria-metrics[840]: 2024-12-04T15:05:48.579Z        info    VictoriaMetrics/lib/logger/flag.go:12   build version: 1.105.0
victoriametrics # [    5.412619] victoria-metrics[840]: 2024-12-04T15:05:48.579Z        info    VictoriaMetrics/lib/logger/flag.go:13   command-line flags
victoriametrics # [    5.413541] victoria-metrics[840]: 2024-12-04T15:05:48.579Z        info    VictoriaMetrics/lib/logger/flag.go:20     -httpListenAddr=":8428"
victoriametrics # [    5.414183] victoria-metrics[840]: 2024-12-04T15:05:48.580Z        info    VictoriaMetrics/lib/logger/flag.go:20     -promscrape.config="/nix/store/8hm50bq57zvg0ncy33bja4r79m76xacd-checked-config"
victoriametrics # [    5.415063] victoria-metrics[840]: 2024-12-04T15:05:48.580Z        info    VictoriaMetrics/lib/logger/flag.go:20     -storageDataPath="/var/lib/victoriametrics"
victoriametrics # [    5.415920] victoria-metrics[840]: 2024-12-04T15:05:48.580Z        info    VictoriaMetrics/app/victoria-metrics/main.go:73 starting VictoriaMetrics at "[:8428]"...
victoriametrics # [    5.416693] victoria-metrics[840]: 2024-12-04T15:05:48.582Z        info    VictoriaMetrics/app/vmstorage/main.go:107       opening storage at "/var/lib/victoriametrics" with -retentionPeriod=1
victoriametrics # [    5.435580] victoria-metrics[840]: 2024-12-04T15:05:48.602Z        info    VictoriaMetrics/lib/memory/memory.go:42 limiting caches to 608415744 bytes, leaving 405610496 bytes to the OS according to -memory.allowedPercent=60
victoriametrics # [    5.636532] victoria-metrics[840]: 2024-12-04T15:05:48.803Z        info    VictoriaMetrics/app/vmstorage/main.go:121       successfully opened storage "/var/lib/victoriametrics" in 0.220 seconds; partsCount: 0; blocksCount: 0; rowsCount: 0; sizeBytes: 0
victoriametrics # [    5.652109] victoria-metrics[840]: 2024-12-04T15:05:48.818Z        info    VictoriaMetrics/app/vmselect/promql/rollup_result_cache.go:127  loading rollupResult cache from "/var/lib/victoriametrics/cache/rollupResult"...
victoriametrics # [    5.667516] victoria-metrics[840]: 2024-12-04T15:05:48.834Z        info    VictoriaMetrics/app/vmselect/promql/rollup_result_cache.go:156  loaded rollupResult cache from "/var/lib/victoriametrics/cache/rollupResult" in 0.016 seconds; entriesCount: 0, sizeBytes: 0
victoriametrics # [    5.674449] victoria-metrics[840]: 2024-12-04T15:05:48.834Z        info    VictoriaMetrics/app/vmselect/prometheus/prometheus.go:1282      limiting -search.maxUniqueTimeseries to 1014026 according to -search.maxConcurrentRequests=2 and remaining memory=405610496 bytes. To increase the limit, reduce -search.maxConcurrentRequests or increase memory available to the process.
victoriametrics # [    5.683606] victoria-metrics[840]: 2024-12-04T15:05:48.850Z        info    VictoriaMetrics/app/victoria-metrics/main.go:84 started VictoriaMetrics in 0.268 seconds
victoriametrics # [    5.688120] victoria-metrics[840]: 2024-12-04T15:05:48.855Z        info    VictoriaMetrics/lib/httpserver/httpserver.go:121        starting server at http://127.0.0.1:8428/
victoriametrics # [    5.692283] victoria-metrics[840]: 2024-12-04T15:05:48.856Z        info    VictoriaMetrics/lib/httpserver/httpserver.go:122        pprof handlers are exposed at http://127.0.0.1:8428/debug/pprof/
victoriametrics # [    5.698865] victoria-metrics[840]: 2024-12-04T15:05:48.866Z        info    VictoriaMetrics/lib/promscrape/scraper.go:115   reading scrape configs from "/nix/store/8hm50bq57zvg0ncy33bja4r79m76xacd-checked-config"
victoriametrics # [    5.708203] victoria-metrics[840]: 2024-12-04T15:05:48.875Z        info    VictoriaMetrics/lib/promscrape/config.go:145    starting service discovery routines...
victoriametrics # [    5.712371] victoria-metrics[840]: 2024-12-04T15:05:48.877Z        info    VictoriaMetrics/lib/promscrape/config.go:151    started 0 service discovery routines in 0.002 seconds
victoriametrics # [    6.447500] systemd[1]: Started VictoriaMetrics time series database.
victoriametrics # [    7.305413] dhcpcd[788]: eth0: soliciting a DHCP lease
(finished: waiting for unit victoriametrics, in 8.26 seconds)
victoriametrics: waiting for TCP port 8428 on localhost
victoriametrics # [    7.393669] NET: Registered PF_PACKET protocol family
victoriametrics # [    7.344151] dhcpcd[788]: eth0: offered 10.0.2.15 from 10.0.2.2
victoriametrics # [    7.347615] dhcpcd[788]: eth0: probing address 10.0.2.15/24
victoriametrics # Connection to localhost (127.0.0.1) 8428 port [tcp/*] succeeded!
(finished: waiting for TCP port 8428 on localhost, in 0.09 seconds)
victoriametrics: must succeed: journalctl -u victoriametrics -o cat | grep 'promscrape.config'
(finished: must succeed: journalctl -u victoriametrics -o cat | grep 'promscrape.config', in 0.02 seconds)
cleanup
kill machine (pid 11)
qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
kill machine (pid 41)
qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 146, in main
    driver.run_tests()
  File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 174, in run_tests
    self.test_script()
  File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 9, in <module>
AssertionError
error: builder for '/nix/store/4ck28pi35gklc62mijr7pvw4788xzsyg-vm-test-run-victoriametrics-external-promscrape-config.drv' failed with exit code 1;
       last 25 log lines:
       > victoriametrics # [    7.344151] dhcpcd[788]: eth0: offered 10.0.2.15 from 10.0.2.2
       > victoriametrics # [    7.347615] dhcpcd[788]: eth0: probing address 10.0.2.15/24
       > victoriametrics # Connection to localhost (127.0.0.1) 8428 port [tcp/*] succeeded!
       > (finished: waiting for TCP port 8428 on localhost, in 0.09 seconds)
       > victoriametrics: must succeed: journalctl -u victoriametrics -o cat | grep 'promscrape.config'
       > (finished: must succeed: journalctl -u victoriametrics -o cat | grep 'promscrape.config', in 0.02 seconds)
       > cleanup
       > kill machine (pid 11)
       > qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
       > kill machine (pid 41)
       > qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.01 seconds)
       > Traceback (most recent call last):
       >   File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
       >     sys.exit(main())
       >              ^^^^^^
       >   File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 146, in main
       >     driver.run_tests()
       >   File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 174, in run_tests
       >     self.test_script()
       >   File "/nix/store/j7znb6fqcng5zisdq28hkjm7vw5d8v7p-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 9, in <module>
       > AssertionError
       For full logs, run 'nix log /nix/store/4ck28pi35gklc62mijr7pvw4788xzsyg-vm-test-run-victoriametrics-external-promscrape-config.drv'.
```
 And fixed by this PR:
```
$ nix-build --attr nixosTests.victoriametrics.external-promscrape-config
...
victoriametrics # [    5.595210] dhcpcd[781]: eth0: carrier acquired
victoriametrics # [    5.599905] systemd[1]: Finished Permit User Sessions.
victoriametrics # [    5.601486] systemd[1]: Started Getty on tty1.
victoriametrics # [    5.601793] systemd[1]: Reached target Login Prompts.
victoriametrics # [    5.604857] dhcpcd[781]: DUID 00:01:00:01:2e:e3:2a:aa:52:54:00:12:34:56
victoriametrics # [    5.605927] dhcpcd[781]: eth0: IAID 00:12:34:56
victoriametrics # [    5.606299] dhcpcd[781]: eth0: adding address fe80::5054:ff:fe12:3456
victoriametrics # [    5.660642] victoria-metrics[831]: 2024-12-04T14:58:50.558Z        info    VictoriaMetrics/lib/logger/flag.go:12   build version: 1.105.0
victoriametrics # [    5.661379] victoria-metrics[831]: 2024-12-04T14:58:50.559Z        info    VictoriaMetrics/lib/logger/flag.go:13   command-line flags
victoriametrics # [    5.662193] victoria-metrics[831]: 2024-12-04T14:58:50.559Z        info    VictoriaMetrics/lib/logger/flag.go:20     -httpListenAddr=":8428"
victoriametrics # [    5.662929] victoria-metrics[831]: 2024-12-04T14:58:50.560Z        info    VictoriaMetrics/lib/logger/flag.go:20     -promscrape.config="/nix/store/3dwvz3wjb2qcfrm770cddmr5d0asz4q0-prometheusConfig.yaml"
victoriametrics # [    5.664050] victoria-metrics[831]: 2024-12-04T14:58:50.560Z        info    VictoriaMetrics/lib/logger/flag.go:20     -storageDataPath="/var/lib/victoriametrics"
victoriametrics # [    5.664728] victoria-metrics[831]: 2024-12-04T14:58:50.560Z        info    VictoriaMetrics/app/victoria-metrics/main.go:73 starting VictoriaMetrics at "[:8428]"...
victoriametrics # [    5.665449] victoria-metrics[831]: 2024-12-04T14:58:50.560Z        info    VictoriaMetrics/app/vmstorage/main.go:107       opening storage at "/var/lib/victoriametrics" with -retentionPeriod=1
victoriametrics # [    5.680135] victoria-metrics[831]: 2024-12-04T14:58:50.578Z        info    VictoriaMetrics/lib/memory/memory.go:42 limiting caches to 608415744 bytes, leaving 405610496 bytes to the OS according to -memory.allowedPercent=60
victoriametrics # [    5.948349] victoria-metrics[831]: 2024-12-04T14:58:50.846Z        info    VictoriaMetrics/app/vmstorage/main.go:121       successfully opened storage "/var/lib/victoriametrics" in 0.286 seconds; partsCount: 0; blocksCount: 0; rowsCount: 0; sizeBytes: 0
victoriametrics # [    5.966131] victoria-metrics[831]: 2024-12-04T14:58:50.863Z        info    VictoriaMetrics/app/vmselect/promql/rollup_result_cache.go:127  loading rollupResult cache from "/var/lib/victoriametrics/cache/rollupResult"...
victoriametrics # [    5.980373] victoria-metrics[831]: 2024-12-04T14:58:50.878Z        info    VictoriaMetrics/app/vmselect/promql/rollup_result_cache.go:156  loaded rollupResult cache from "/var/lib/victoriametrics/cache/rollupResult" in 0.015 seconds; entriesCount: 0, sizeBytes: 0
victoriametrics # [    5.986375] victoria-metrics[831]: 2024-12-04T14:58:50.878Z        info    VictoriaMetrics/app/vmselect/prometheus/prometheus.go:1282      limiting -search.maxUniqueTimeseries to 1014026 according to -search.maxConcurrentRequests=2 and remaining memory=405610496 bytes. To increase the limit, reduce -search.maxConcurrentRequests or increase memory available to the process.
victoriametrics # [    5.997348] victoria-metrics[831]: 2024-12-04T14:58:50.895Z        info    VictoriaMetrics/app/victoria-metrics/main.go:84 started VictoriaMetrics in 0.335 seconds
victoriametrics # [    6.002151] victoria-metrics[831]: 2024-12-04T14:58:50.900Z        info    VictoriaMetrics/lib/httpserver/httpserver.go:121        starting server at http://127.0.0.1:8428/
victoriametrics # [    6.006549] victoria-metrics[831]: 2024-12-04T14:58:50.904Z        info    VictoriaMetrics/lib/httpserver/httpserver.go:122        pprof handlers are exposed at http://127.0.0.1:8428/debug/pprof/
victoriametrics # [    6.011901] victoria-metrics[831]: 2024-12-04T14:58:50.909Z        info    VictoriaMetrics/lib/promscrape/scraper.go:115   reading scrape configs from "/nix/store/3dwvz3wjb2qcfrm770cddmr5d0asz4q0-prometheusConfig.yaml"
victoriametrics # [    6.029486] victoria-metrics[831]: 2024-12-04T14:58:50.927Z        info    VictoriaMetrics/lib/promscrape/config.go:145    starting service discovery routines...
victoriametrics # [    6.033472] victoria-metrics[831]: 2024-12-04T14:58:50.930Z        info    VictoriaMetrics/lib/promscrape/config.go:151    started 1 service discovery routines in 0.003 seconds
victoriametrics # [    6.038710] victoria-metrics[831]: 2024-12-04T14:58:50.937Z        info    VictoriaMetrics/lib/promscrape/scraper.go:434   static_configs: added targets: 1, removed targets: 0; total targets: 1
victoriametrics # [    6.574785] victoria-metrics[831]: 2024-12-04T14:58:51.472Z        info    VictoriaMetrics/lib/storage/partition.go:202    creating a partition "2024_12" with smallPartsPath="/var/lib/victoriametrics/data/small/2024_12", bigPartsPath="/var/lib/victoriametrics/data/big/2024_12"
victoriametrics # [    6.601671] victoria-metrics[831]: 2024-12-04T14:58:51.499Z        info    VictoriaMetrics/lib/storage/partition.go:211    partition "2024_12" has been created
victoriametrics # [    6.693616] systemd[1]: Started VictoriaMetrics time series database.
victoriametrics # [    7.070150] dhcpcd[781]: eth0: soliciting a DHCP lease
victoriametrics # [    7.154174] NET: Registered PF_PACKET protocol family
victoriametrics # [    7.103164] dhcpcd[781]: eth0: offered 10.0.2.15 from 10.0.2.2
victoriametrics # [    7.105457] dhcpcd[781]: eth0: probing address 10.0.2.15/24
(finished: waiting for unit victoriametrics, in 8.45 seconds)
victoriametrics: waiting for TCP port 8428 on localhost
victoriametrics # Connection to localhost (127.0.0.1) 8428 port [tcp/*] succeeded!
(finished: waiting for TCP port 8428 on localhost, in 0.07 seconds)
victoriametrics: must succeed: journalctl -u victoriametrics -o cat | grep 'promscrape.config'
(finished: must succeed: journalctl -u victoriametrics -o cat | grep 'promscrape.config', in 0.04 seconds)
victoriametrics: waiting for success: curl -sf 'http://localhost:8428/api/v1/query?query=node_exporter_build_info\{instance="node:9100"\}' | jq '.data.result[0].value[1]' | grep '"1"'
victoriametrics # [    7.718289] victoria-metrics[831]: 2024-12-04T14:58:52.616Z        info    VictoriaMetrics/app/vmselect/querystats/querystats.go:69        enabled query stats tracking at `/api/v1/status/top_queries` with -search.queryStats.lastQueriesCount=20000, -search.queryStats.minQueryDuration=1ms
victoriametrics # [    7.788644] dhcpcd[781]: eth0: soliciting an IPv6 router
victoriametrics # [    7.790274] dhcpcd[781]: eth0: Router Advertisement from fe80::2
victoriametrics # [    7.792081] dhcpcd[781]: eth0: adding address fec0::5054:ff:fe12:3456/64
victoriametrics # [    7.793980] dhcpcd[781]: eth0: adding route to fec0::/64
victoriametrics # [    7.795647] dhcpcd[781]: eth0: adding default route via fe80::2
victoriametrics # [   12.123827] dhcpcd[781]: eth0: leased 10.0.2.15 for 86400 seconds
victoriametrics # [   12.126326] dhcpcd[781]: eth0: adding route to 10.0.2.0/24
victoriametrics # [   12.128301] dhcpcd[781]: eth0: adding default route via 10.0.2.2
victoriametrics # [   12.285180] systemd[1]: Started DHCP Client.
victoriametrics # [   12.290442] systemd[1]: Reached target Network is Online.
victoriametrics # [   12.292752] systemd[1]: Reached target Multi-User System.
victoriametrics # [   12.295446] systemd[1]: Startup finished in 1.917s (kernel) + 10.376s (userspace) = 12.294s.

(finished: waiting for success: curl -sf 'http://localhost:8428/api/v1/query?query=node_exporter_build_info\{instance="node:9100"\}' | jq '.data.result[0].value[1]' | grep '"1"', in 28.98 seconds)
(finished: run the VM test script, in 45.28 seconds)
test script finished in 45.38s
cleanup
kill machine (pid 11)
qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
kill machine (pid 47)
qemu-kvm: terminating on signal 15 from pid 8 (/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.02 seconds)
/nix/store/mgzgcnl2fjx3w2ywf4cx3mn9m52xpjlc-vm-test-run-victoriametrics-external-promscrape-config
```
