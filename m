From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: return to merged runtime directory; preserve runtime directories
Date: Fri, 15 Dec 2023 13:43:49 +0000
Message-ID: <274460.c1857904475@nixpkgs.nixlore.dev>
In-Reply-To: <274460@nixpkgs.nixlore.dev>
References: <274460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274460#issuecomment-1857904475
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prometheus exporter test consistently fails for me.

```
kea # [    6.007570] systemd[1]: Startup finished in 1.943s (kernel) + 4.063s (userspace) = 6.007s.
kea # [    6.124946] kea-dhcp4[928]: 2023-12-15 13:43:46.960 INFO  [kea-dhcp4.dhcp4/928.139836109307968] DHCP4_STARTING Kea DHCPv4 server version 2.4.1 (stable) starting
kea # [    6.126092] kea-dhcp6[929]: 2023-12-15 13:43:46.961 INFO  [kea-dhcp6.dhcp6/929.139678199828544] DHCP6_STARTING Kea DHCPv6 server version 2.4.1 (stable) starting
kea # [    6.139858] kea-dhcp6[929]: 2023-12-15 13:43:46.975 INFO  [kea-dhcp6.hosts/929.139678199828544] HOSTS_BACKENDS_REGISTERED the following host backend types are available: mysql postgresql
kea # [    6.141974] kea-dhcp4[928]: 2023-12-15 13:43:46.977 INFO  [kea-dhcp4.hosts/928.139836109307968] HOSTS_BACKENDS_REGISTERED the following host backend types are available: mysql postgresql
kea # [    6.142906] kea-dhcp6[929]: 2023-12-15 13:43:46.978 WARN  [kea-dhcp6.dhcpsrv/929.139678199828544] DHCPSRV_MT_DISABLED_QUEUE_CONTROL disabling dhcp queue control when multi-threading is enabled.
kea # [    6.143699] kea-dhcp6[929]: 2023-12-15 13:43:46.978 WARN  [kea-dhcp6.dhcp6/929.139678199828544] DHCP6_RESERVATIONS_LOOKUP_FIRST_ENABLED Multi-threading is enabled and host reservations lookup is always performed first.
kea # [    6.149638] kea-dhcp6[929]: 2023-12-15 13:43:46.984 INFO  [kea-dhcp6.commands/929.139678199828544] COMMAND_ACCEPTOR_START Starting to accept connections via unix domain socket bound to /run/kea/dhcp6.sock
kea # [    6.151531] kea-dhcp4[928]: 2023-12-15 13:43:46.986 WARN  [kea-dhcp4.dhcpsrv/928.139836109307968] DHCPSRV_MT_DISABLED_QUEUE_CONTROL disabling dhcp queue control when multi-threading is enabled.
kea # [    6.152589] kea-dhcp6[929]: 2023-12-15 13:43:46.988 INFO  [kea-dhcp6.dhcp6/929.139678199828544] DHCP6_CONFIG_COMPLETE DHCPv6 server has completed configuration: no IPv6 subnets!; DDNS: disabled
kea # [    6.154796] kea-dhcp4[928]: 2023-12-15 13:43:46.989 WARN  [kea-dhcp4.dhcp4/928.139836109307968] DHCP4_RESERVATIONS_LOOKUP_FIRST_ENABLED Multi-threading is enabled and host reservations lookup is always performed first.
kea # [    6.158301] kea-dhcp4[928]: 2023-12-15 13:43:46.991 INFO  [kea-dhcp4.commands/928.139836109307968] COMMAND_ACCEPTOR_START Starting to accept connections via unix domain socket bound to /run/kea/dhcp4.sock
kea # [    6.183486] kea-dhcp4[928]: 2023-12-15 13:43:46.992 INFO  [kea-dhcp4.dhcp4/928.139836109307968] DHCP4_CONFIG_COMPLETE DHCPv4 server has completed configuration: no IPv4 subnets!; DDNS: disabled
kea # [    6.322917] kea-dhcp6[929]: 2023-12-15 13:43:47.158 INFO  [kea-dhcp6.dhcpsrv/929.139678199828544] DHCPSRV_MEMFILE_DB opening memory file lease database: type=memfile universe=6
kea # [    6.324743] kea-dhcp4[928]: 2023-12-15 13:43:47.159 INFO  [kea-dhcp4.dhcpsrv/928.139836109307968] DHCPSRV_MEMFILE_DB opening memory file lease database: type=memfile universe=4
kea # [    6.331968] kea-dhcp6[929]: 2023-12-15 13:43:47.167 INFO  [kea-dhcp6.dhcpsrv/929.139678199828544] DHCPSRV_MEMFILE_LEASE_FILE_LOAD loading leases from file /var/lib/kea/kea-leases6.csv
kea # [    6.333069] kea-dhcp4[928]: 2023-12-15 13:43:47.168 INFO  [kea-dhcp4.dhcpsrv/928.139836109307968] DHCPSRV_MEMFILE_LEASE_FILE_LOAD loading leases from file /var/lib/kea/kea-leases4.csv
kea # [    6.333980] kea-dhcp6[929]: 2023-12-15 13:43:47.169 INFO  [kea-dhcp6.dhcpsrv/929.139678199828544] DHCPSRV_MEMFILE_BUILD_EXTENDED_INFO_TABLES6 building extended info tables saw 0 leases, extended info sanity checks modified 0 / updated 0 leases and 0 leases were entered into tables
kea # [    6.335249] kea-dhcp4[928]: 2023-12-15 13:43:47.169 INFO  [kea-dhcp4.dhcpsrv/928.139836109307968] DHCPSRV_MEMFILE_EXTRACT_EXTENDED_INFO4 extracting extended info saw 0 leases, extended info sanity checks modified 0 / updated 0 leases and 0 leases have relay or remote id
kea # [    6.337148] kea-dhcp6[929]: 2023-12-15 13:43:47.172 INFO  [kea-dhcp6.dhcpsrv/929.139678199828544] DHCPSRV_MEMFILE_LFC_SETUP setting up the Lease File Cleanup interval to 3600 sec
kea # [    6.339701] kea-dhcp4[928]: 2023-12-15 13:43:47.172 INFO  [kea-dhcp4.dhcpsrv/928.139836109307968] DHCPSRV_MEMFILE_LFC_SETUP setting up the Lease File Cleanup interval to 3600 sec
kea # [    6.340481] kea-dhcp4[928]: 2023-12-15 13:43:47.173 WARN  [kea-dhcp4.dhcpsrv/928.139836109307968] DHCPSRV_NO_SOCKETS_OPEN no interface configured to listen to DHCP traffic
kea # [    6.341312] kea-dhcp4[928]: 2023-12-15 13:43:47.174 WARN  [kea-dhcp4.dhcp4/928.139836109307968] DHCP4_MULTI_THREADING_INFO enabled: yes, number of threads: 1, queue size: 64
kea # [    6.342076] kea-dhcp4[928]: 2023-12-15 13:43:47.174 INFO  [kea-dhcp4.dhcp4/928.139836109307968] DHCP4_STARTED Kea DHCPv4 server version 2.4.1 started
kea # [    6.342774] kea-dhcp6[929]: 2023-12-15 13:43:47.173 INFO  [kea-dhcp6.dhcp6/929.139678199828544] DHCP6_USING_SERVERID server is using server-id 00:01:00:01:2d:0f:14:93:52:54:00:12:34:56 and stores in the file /var/lib/kea/kea-dhcp6-serverid
kea # [    6.343830] kea-dhcp6[929]: 2023-12-15 13:43:47.173 WARN  [kea-dhcp6.dhcpsrv/929.139678199828544] DHCPSRV_NO_SOCKETS_OPEN no interface configured to listen to DHCP traffic
kea # [    6.344612] kea-dhcp6[929]: 2023-12-15 13:43:47.174 WARN  [kea-dhcp6.dhcp6/929.139678199828544] DHCP6_MULTI_THREADING_INFO enabled: yes, number of threads: 1, queue size: 64
kea # [    6.345431] kea-dhcp6[929]: 2023-12-15 13:43:47.174 INFO  [kea-dhcp6.dhcp6/929.139678199828544] DHCP6_STARTED Kea DHCPv6 server version 2.4.1 started
kea # [    6.747774] kea-exporter[930]: Listening on http://0.0.0.0:9547
kea # [    6.748256] kea-exporter[930]: Socket at /run/kea/dhcp4.sock does not exist. Is Kea running?
kea # [    6.764123] systemd[1]: prometheus-kea-exporter.service: Main process exited, code=exited, status=1/FAILURE
kea # [    6.764746] systemd[1]: prometheus-kea-exporter.service: Failed with result 'exit-code'.
kea # [    6.836906] dhcpcd[699]: eth0: Router Advertisement from fe80::2
kea # [    6.837619] dhcpcd[699]: eth0: adding address fec0::5054:ff:fe12:3456/64
kea # [    6.838385] dhcpcd[699]: eth0: adding route to fec0::/64
kea # [    6.838912] dhcpcd[699]: eth0: adding default route via fe80::2
kea # [    6.995050] systemd[1]: prometheus-kea-exporter.service: Scheduled restart job, restart counter is at 1.
kea # [    7.003025] systemd[1]: Started prometheus-kea-exporter.service.
(finished: waiting for unit kea-dhcp4-server.service, in 7.29 seconds)
kea: waiting for unit kea-dhcp6-server.service
(finished: waiting for unit kea-dhcp6-server.service, in 0.04 seconds)
kea: waiting for file '/run/kea/dhcp4.sock'
(finished: waiting for file '/run/kea/dhcp4.sock', in 0.01 seconds)
kea: waiting for file '/run/kea/dhcp6.sock'
(finished: waiting for file '/run/kea/dhcp6.sock', in 0.02 seconds)
kea: waiting for unit prometheus-kea-exporter.service
(finished: waiting for unit prometheus-kea-exporter.service, in 0.04 seconds)
kea: waiting for TCP port 9547 on localhost
kea # [    7.283955] kea-exporter[950]: Listening on http://0.0.0.0:9547
kea # [    7.284460] kea-exporter[950]: Socket at /run/kea/dhcp4.sock does not exist. Is Kea running?
kea # [    7.298938] systemd[1]: prometheus-kea-exporter.service: Main process exited, code=exited, status=1/FAILURE
kea # [    7.299603] systemd[1]: prometheus-kea-exporter.service: Failed with result 'exit-code'.
kea # [    7.650083] systemd[1]: prometheus-kea-exporter.service: Scheduled restart job, restart counter is at 2.
kea # [    7.658482] systemd[1]: Started prometheus-kea-exporter.service.
kea # [    7.890833] kea-exporter[975]: Listening on http://0.0.0.0:9547
kea # [    7.891306] kea-exporter[975]: Socket at /run/kea/dhcp4.sock does not exist. Is Kea running?
kea # [    7.906445] systemd[1]: prometheus-kea-exporter.service: Main process exited, code=exited, status=1/FAILURE
kea # [    7.907044] systemd[1]: prometheus-kea-exporter.service: Failed with result 'exit-code'.
kea # [    8.060981] systemd[1]: prometheus-kea-exporter.service: Scheduled restart job, restart counter is at 3.
kea # [    8.069832] systemd[1]: Started prometheus-kea-exporter.service.
kea # [    8.327478] kea-exporter[980]: Listening on http://0.0.0.0:9547
kea # [    8.327937] kea-exporter[980]: Socket at /run/kea/dhcp4.sock does not exist. Is Kea running?
kea # [    8.344028] systemd[1]: prometheus-kea-exporter.service: Main process exited, code=exited, status=1/FAILURE
kea # [    8.344653] systemd[1]: prometheus-kea-exporter.service: Failed with result 'exit-code'.
kea # [    8.696745] systemd[1]: prometheus-kea-exporter.service: Scheduled restart job, restart counter is at 4.
kea # [    8.714102] systemd[1]: Started prometheus-kea-exporter.service.
kea # [    8.942677] kea-exporter[995]: Listening on http://0.0.0.0:9547
kea # [    8.943119] kea-exporter[995]: Socket at /run/kea/dhcp4.sock does not exist. Is Kea running?
kea # [    8.959956] systemd[1]: prometheus-kea-exporter.service: Main process exited, code=exited, status=1/FAILURE
kea # [    8.960580] systemd[1]: prometheus-kea-exporter.service: Failed with result 'exit-code'.
kea # [    9.312799] systemd[1]: prometheus-kea-exporter.service: Scheduled restart job, restart counter is at 5.
kea # [    9.319841] systemd[1]: prometheus-kea-exporter.service: Start request repeated too quickly.
kea # [    9.323177] systemd[1]: prometheus-kea-exporter.service: Failed with result 'exit-code'.
kea # [    9.328446] systemd[1]: Failed to start prometheus-kea-exporter.service.
