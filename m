From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.networking.scripted.dhcpSimple is very flaky
Date: Mon, 02 Dec 2024 16:26:12 +0000
Message-ID: <360089.c2512046794@nixpkgs.nixlore.dev>
In-Reply-To: <360089@nixpkgs.nixlore.dev>
References: <360089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360089#issuecomment-2512046794
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's reproducible on the community aarch64 NixOS box, the log looks like this:
```
<..............................>
router # [    9.159115] systemd[1]: Startup finished in 2.922s (kernel) + 6.229s (userspace) = 9.152s.
router # [    9.166208] systemd[1]: Starting Virtual Console Setup...
client # [    9.657703] dhcpcd[762]: enp2s0: soliciting a DHCP lease
router # [    9.212372] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
router # [    9.223873] systemd[1]: Stopped Virtual Console Setup.
router # [    9.228766] systemd[1]: Starting Virtual Console Setup...
(finished: waiting for unit network.target, in 9.65 seconds)
router: waiting for the VM to finish booting
router: Guest shell says: b'Spawning backdoor root shell...\n'
router: connected to guest root shell
router: (connecting took 0.00 seconds)
(finished: waiting for the VM to finish booting, in 0.00 seconds)
router: waiting for unit network-online.target
router # [    9.545404] kea-dhcp6[815]: 2024-12-02 16:22:54.561 INFO  [kea-dhcp6.dhcp6/815.281473528619040] DHCP6_STARTING Kea DHCPv6 server version 2.6.1 (stable) starting
router # [    9.546820] kea-dhcp4[814]: 2024-12-02 16:22:54.561 INFO  [kea-dhcp4.dhcp4/814.281473612312608] DHCP4_STARTING Kea DHCPv4 server version 2.6.1 (stable) starting
(finished: waiting for unit network-online.target, in 0.14 seconds)
subtest: Wait until we have an ip address on each interface
client: waiting for success: ip addr show dev enp1s0 | grep -q '192.168.1'
router # [    9.561717] kea-dhcp6[815]: 2024-12-02 16:22:54.577 INFO  [kea-dhcp6.commands/815.281473528619040] COMMAND_RECEIVED Received command 'config-set'
router # [    9.563208] kea-dhcp4[814]: 2024-12-02 16:22:54.578 INFO  [kea-dhcp4.commands/814.281473612312608] COMMAND_RECEIVED Received command 'config-set'
router # [    9.566324] kea-dhcp6[815]: 2024-12-02 16:22:54.582 INFO  [kea-dhcp6.hosts/815.281473528619040] HOSTS_BACKENDS_REGISTERED the following host backend types are available: mysql postgresql
router # [    9.567614] kea-dhcp4[814]: 2024-12-02 16:22:54.582 INFO  [kea-dhcp4.hosts/814.281473612312608] HOSTS_BACKENDS_REGISTERED the following host backend types are available: mysql postgresql
router # [    9.575689] kea-dhcp4[814]: 2024-12-02 16:22:54.591 WARN  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_MT_DISABLED_QUEUE_CONTROL disabling dhcp queue control when multi-threading is enabled.
router # [    9.577772] kea-dhcp4[814]: 2024-12-02 16:22:54.591 WARN  [kea-dhcp4.dhcp4/814.281473612312608] DHCP4_RESERVATIONS_LOOKUP_FIRST_ENABLED Multi-threading is enabled and host reservations lookup is always performed first.
router # [    9.580448] kea-dhcp6[815]: 2024-12-02 16:22:54.592 WARN  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_MT_DISABLED_QUEUE_CONTROL disabling dhcp queue control when multi-threading is enabled.
router # [    9.585593] kea-dhcp6[815]: 2024-12-02 16:22:54.592 WARN  [kea-dhcp6.dhcp6/815.281473528619040] DHCP6_RESERVATIONS_LOOKUP_FIRST_ENABLED Multi-threading is enabled and host reservations lookup is always performed first.
router # [    9.589926] kea-dhcp6[815]: 2024-12-02 16:22:54.605 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_NEW_SUBNET6 a new subnet has been added to configuration: fd00:1234:5678:1::/64 with params: valid-lifetime=7200, rapid-commit is false
router # [    9.597028] kea-dhcp4[814]: 2024-12-02 16:22:54.604 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_NEW_SUBNET4 a new subnet has been added to configuration: 192.168.1.0/24 with params: valid-lifetime=7200
router # [    9.601315] kea-dhcp6[815]: 2024-12-02 16:22:54.606 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_NEW_SUBNET6 a new subnet has been added to configuration: fd00:1234:5678:2::/64 with params: valid-lifetime=7200, rapid-commit is false
router # [    9.602865] kea-dhcp6[815]: 2024-12-02 16:22:54.606 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_NEW_SUBNET6 a new subnet has been added to configuration: fd00:1234:5678:3::/64 with params: valid-lifetime=7200, rapid-commit is false
router # [    9.606243] kea-dhcp6[815]: 2024-12-02 16:22:54.611 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_SOCKET_TYPE_SELECT using socket type raw
router # [    9.611477] kea-dhcp6[815]: 2024-12-02 16:22:54.611 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_ADD_IFACE listening on interface eth1
router # [    9.613473] kea-dhcp6[815]: 2024-12-02 16:22:54.611 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_ADD_IFACE listening on interface eth2
router # [    9.615329] kea-dhcp6[815]: 2024-12-02 16:22:54.611 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_ADD_IFACE listening on interface eth3
router # [    9.617434] kea-dhcp6[815]: 2024-12-02 16:22:54.612 INFO  [kea-dhcp6.dhcp6/815.281473528619040] DHCP6_CONFIG_COMPLETE DHCPv6 server has completed configuration: added IPv6 subnets: 3; DDNS: disabled
router # [    9.619368] kea-dhcp4[814]: 2024-12-02 16:22:54.625 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_NEW_SUBNET4 a new subnet has been added to configuration: 192.168.2.0/24 with params: valid-lifetime=7200
router # [    9.621229] kea-dhcp4[814]: 2024-12-02 16:22:54.625 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_NEW_SUBNET4 a new subnet has been added to configuration: 192.168.3.0/24 with params: valid-lifetime=7200
router # [    9.623414] kea-dhcp4[814]: 2024-12-02 16:22:54.626 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_SOCKET_TYPE_SELECT using socket type raw
router # [    9.625964] kea-dhcp4[814]: 2024-12-02 16:22:54.626 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_SOCKET_TYPE_SELECT using socket type raw
router # [    9.628615] kea-dhcp4[814]: 2024-12-02 16:22:54.626 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_ADD_IFACE listening on interface eth1
router # [    9.630444] kea-dhcp4[814]: 2024-12-02 16:22:54.626 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_ADD_IFACE listening on interface eth2
router # [    9.632059] kea-dhcp4[814]: 2024-12-02 16:22:54.626 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_ADD_IFACE listening on interface eth3
router # [    9.633992] kea-dhcp4[814]: 2024-12-02 16:22:54.626 INFO  [kea-dhcp4.dhcp4/814.281473612312608] DHCP4_CONFIG_COMPLETE DHCPv4 server has completed configuration: added IPv4 subnets: 3; DDNS: disabled
router # [    9.647177] kea-dhcp4[814]: 2024-12-02 16:22:54.663 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_MEMFILE_DB opening memory file lease database: type=memfile universe=4
router # [    9.649891] kea-dhcp6[815]: 2024-12-02 16:22:54.663 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_MEMFILE_DB opening memory file lease database: type=memfile universe=6
router # [    9.654561] kea-dhcp6[815]: 2024-12-02 16:22:54.670 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_MEMFILE_LEASE_FILE_LOAD loading leases from file /var/lib/kea/kea-leases6.csv
router # [    9.657009] kea-dhcp4[814]: 2024-12-02 16:22:54.672 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_MEMFILE_LEASE_FILE_LOAD loading leases from file /var/lib/kea/kea-leases4.csv
router # [    9.658748] kea-dhcp4[814]: 2024-12-02 16:22:54.672 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_MEMFILE_EXTRACT_EXTENDED_INFO4 extracting extended info saw 0 leases, extended info sanity checks modified 0 / updated 0 leases and 0 leases have relay or remote id
router # [    9.662087] kea-dhcp6[815]: 2024-12-02 16:22:54.673 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_MEMFILE_BUILD_EXTENDED_INFO_TABLES6 building extended info tables saw 0 leases, extended info sanity checks modified 0 leases and 0 leases were entered into tables
router # [    9.665183] kea-dhcp6[815]: 2024-12-02 16:22:54.678 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_MEMFILE_LFC_SETUP setting up the Lease File Cleanup interval to 3600 sec
router # [    9.667138] kea-dhcp4[814]: 2024-12-02 16:22:54.678 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_MEMFILE_LFC_SETUP setting up the Lease File Cleanup interval to 3600 sec
router # [    9.671125] kea-dhcp6[815]: 2024-12-02 16:22:54.685 INFO  [kea-dhcp6.dhcp6/815.281473528619040] DHCP6_USING_SERVERID server is using server-id 00:01:00:01:2e:e0:9b:5e:52:54:00:12:01:02 and stores in the file /var/lib/kea/kea-dhcp6-serverid
router # [    9.675153] kea-dhcp6[815]: 2024-12-02 16:22:54.688 WARN  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_OPEN_SOCKET_FAIL failed to open socket: Failed to open multicast socket on interface eth1, reason: Failed to open link-local socket on interface eth1: Failed to bind socket 11 to fe80::5054:ff:fe12:102/port=547: Cannot assign requested address
router # [    9.677895] kea-dhcp6[815]: 2024-12-02 16:22:54.688 WARN  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_OPEN_SOCKET_FAIL failed to open socket: Failed to open multicast socket on interface eth2, reason: Failed to open link-local socket on interface eth2: Failed to bind socket 11 to fe80::5054:ff:fe12:202/port=547: Cannot assign requested address
router # [    9.681607] kea-dhcp6[815]: 2024-12-02 16:22:54.688 WARN  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_OPEN_SOCKET_FAIL failed to open socket: Failed to open multicast socket on interface eth3, reason: Failed to open link-local socket on interface eth3: Failed to bind socket 11 to fe80::5054:ff:fe12:302/port=547: Cannot assign requested address
router # [    9.683940] kea-dhcp6[815]: 2024-12-02 16:22:54.688 WARN  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_NO_SOCKETS_OPEN no interface configured to listen to DHCP traffic
router # [    9.685330] kea-dhcp6[815]: 2024-12-02 16:22:54.690 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_NA leases in subnet fd00:1234:5678:1::/64
router # [    9.686806] kea-dhcp6[815]: 2024-12-02 16:22:54.690 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_TA leases in subnet fd00:1234:5678:1::/64
router # [    9.688553] kea-dhcp6[815]: 2024-12-02 16:22:54.690 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_PD leases in subnet fd00:1234:5678:1::/64
router # [    9.690159] kea-dhcp6[815]: 2024-12-02 16:22:54.690 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_NA leases in subnet fd00:1234:5678:2::/64
router # [    9.691673] kea-dhcp6[815]: 2024-12-02 16:22:54.690 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_TA leases in subnet fd00:1234:5678:2::/64
router # [    9.693419] kea-dhcp6[815]: 2024-12-02 16:22:54.690 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_PD leases in subnet fd00:1234:5678:2::/64
router # [    9.694964] kea-dhcp6[815]: 2024-12-02 16:22:54.691 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_NA leases in subnet fd00:1234:5678:3::/64
router # [    9.696943] kea-dhcp6[815]: 2024-12-02 16:22:54.691 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_TA leases in subnet fd00:1234:5678:3::/64
router # [    9.698440] kea-dhcp6[815]: 2024-12-02 16:22:54.691 INFO  [kea-dhcp6.dhcpsrv/815.281473528619040] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for IA_PD leases in subnet fd00:1234:5678:3::/64
router # [    9.700163] kea-dhcp6[815]: 2024-12-02 16:22:54.697 WARN  [kea-dhcp6.dhcp6/815.281473528619040] DHCP6_MULTI_THREADING_INFO enabled: yes, number of threads: 1, queue size: 64
router # [    9.701624] kea-dhcp6[815]: 2024-12-02 16:22:54.698 INFO  [kea-dhcp6.dhcp6/815.281473528619040] DHCP6_STARTED Kea DHCPv6 server version 2.6.1 started
router # [    9.704490] kea-dhcp4[814]: 2024-12-02 16:22:54.720 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for V4 leases in subnet 192.168.1.0/24
router # [    9.706990] kea-dhcp4[814]: 2024-12-02 16:22:54.720 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for V4 leases in subnet 192.168.2.0/24
router # [    9.708438] kea-dhcp4[814]: 2024-12-02 16:22:54.720 INFO  [kea-dhcp4.dhcpsrv/814.281473612312608] DHCPSRV_CFGMGR_USE_ALLOCATOR using the iterative allocator for V4 leases in subnet 192.168.3.0/24
router # [    9.710095] kea-dhcp4[814]: 2024-12-02 16:22:54.722 WARN  [kea-dhcp4.dhcp4/814.281473612312608] DHCP4_MULTI_THREADING_INFO enabled: yes, number of threads: 1, queue size: 64
router # [    9.711377] kea-dhcp4[814]: 2024-12-02 16:22:54.723 INFO  [kea-dhcp4.dhcp4/814.281473612312608] DHCP4_STARTED Kea DHCPv4 server version 2.6.1 started
client # [   10.180833] systemd[1]: Finished Virtual Console Setup.
client # [   10.201634] dhcpcd[762]: enp1s0: soliciting a DHCP lease
router # [    9.759771] kea-dhcp4[814]: 2024-12-02 16:22:54.776 INFO  [kea-dhcp4.dhcp4/814.281473545597280] DHCP4_QUERY_LABEL received query: [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e
router # [    9.762182] kea-dhcp4[814]: 2024-12-02 16:22:54.778 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_RECEIVED [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e: DHCPDISCOVER (type 1) received from 0.0.0.0 to 255.255.255.255 on interface eth1
router # [    9.767678] kea-dhcp4[814]: 2024-12-02 16:22:54.784 INFO  [kea-dhcp4.leases/814.281473545597280] DHCP4_LEASE_OFFER [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e: lease 192.168.1.2 will be offered
client # [   10.226185] dhcpcd[762]: enp1s0: offered 192.168.1.2 from 192.168.1.1
router # [    9.770514] kea-dhcp4[814]: 2024-12-02 16:22:54.787 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_SEND [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e: trying to send packet DHCPOFFER (type 2) from 192.168.1.1:67 to 192.168.1.2:68 on interface eth1
router # [    9.773246] kea-dhcp4[814]: 2024-12-02 16:22:54.789 INFO  [kea-dhcp4.dhcp4/814.281473545597280] DHCP4_QUERY_LABEL received query: [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e
router # [    9.775659] kea-dhcp4[814]: 2024-12-02 16:22:54.789 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_RECEIVED [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e: DHCPREQUEST (type 3) received from 0.0.0.0 to 255.255.255.255 on interface eth1
client # [   10.233606] dhcpcd[762]: enp1s0: leased 192.168.1.2 for 7200 seconds
client # [   10.234511] dhcpcd[762]: enp1s0: adding route to 192.168.1.0/24
router # [    9.778321] kea-dhcp4[814]: 2024-12-02 16:22:54.794 INFO  [kea-dhcp4.leases/814.281473545597280] DHCP4_LEASE_ALLOC [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e: lease 192.168.1.2 has been allocated for 7200 seconds
client # [   10.235020] dhcpcd[762]: enp1s0: adding default route via 192.168.1.1
router # [    9.779977] kea-dhcp4[814]: 2024-12-02 16:22:54.794 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_SEND [hwtype=1 52:54:00:12:01:01], cid=[no info], tid=0x1a13621e: trying to send packet DHCPACK (type 5) from 192.168.1.1:67 to 192.168.1.2:68 on interface eth1
client # [   10.379000] systemd[1]: Started DHCP Client.
client # [   10.381444] dhcpcd[762]: enp1s0: soliciting an IPv6 router
client # [   10.384460] systemd[1]: Reached target Network is Online.
client # [   10.385362] dhcpcd[762]: enp1s0: Router Advertisement from fe80::5054:ff:fe12:102
client # [   10.385925] systemd[1]: Reached target Multi-User System.
client # [   10.386329] dhcpcd[762]: enp1s0: no global addresses for default route
client # [   10.386903] systemd[1]: Startup finished in 3.303s (kernel) + 7.079s (userspace) = 10.383s.
client # [   10.387503] dhcpcd[762]: enp1s0: adding route to fd00:1234:5678:1::/64
router # [   10.033080] systemd[1]: Finished Virtual Console Setup.
client # [   10.533633] dhcpcd[762]: enp1s0: soliciting a DHCPv6 lease
client # [   10.717152] dhcpcd[762]: enp2s0: soliciting an IPv6 router
client # [   10.718419] dhcpcd[762]: enp2s0: Router Advertisement from fe80::5054:ff:fe12:202
client # [   10.719059] dhcpcd[762]: enp2s0: no global addresses for default route
client # [   10.719640] dhcpcd[762]: enp2s0: adding route to fd00:1234:5678:2::/64
client # [   10.824959] dhcpcd[762]: enp2s0: soliciting a DHCPv6 lease
(finished: waiting for success: ip addr show dev enp1s0 | grep -q '192.168.1', in 1.21 seconds)
client: waiting for success: ip addr show dev enp1s0 | grep -q 'fd00:1234:5678:1:'
router # [   13.387722] kea-dhcp4[814]: 2024-12-02 16:22:58.403 INFO  [kea-dhcp4.dhcp4/814.281473545597280] DHCP4_QUERY_LABEL received query: [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8
router # [   13.391061] kea-dhcp4[814]: 2024-12-02 16:22:58.403 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_RECEIVED [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8: DHCPDISCOVER (type 1) received from 0.0.0.0 to 255.255.255.255 on interface eth2
client # [   13.851713] dhcpcd[762]: enp2s0: offered 192.168.2.2 from 192.168.2.1
router # [   13.395283] kea-dhcp4[814]: 2024-12-02 16:22:58.403 INFO  [kea-dhcp4.leases/814.281473545597280] DHCP4_LEASE_OFFER [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8: lease 192.168.2.2 will be offered
router # [   13.398989] kea-dhcp4[814]: 2024-12-02 16:22:58.403 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_SEND [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8: trying to send packet DHCPOFFER (type 2) from 192.168.2.1:67 to 192.168.2.2:68 on interface eth2
router # [   13.404616] kea-dhcp4[814]: 2024-12-02 16:22:58.420 INFO  [kea-dhcp4.dhcp4/814.281473545597280] DHCP4_QUERY_LABEL received query: [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8
router # [   13.407588] kea-dhcp4[814]: 2024-12-02 16:22:58.420 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_RECEIVED [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8: DHCPREQUEST (type 3) received from 0.0.0.0 to 255.255.255.255 on interface eth2
router # [   13.411858] kea-dhcp4[814]: 2024-12-02 16:22:58.420 INFO  [kea-dhcp4.leases/814.281473545597280] DHCP4_LEASE_ALLOC [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8: lease 192.168.2.2 has been allocated for 7200 seconds
router # [   13.415636] kea-dhcp4[814]: 2024-12-02 16:22:58.420 INFO  [kea-dhcp4.packets/814.281473545597280] DHCP4_PACKET_SEND [hwtype=1 52:54:00:12:02:01], cid=[no info], tid=0xd560e1b8: trying to send packet DHCPACK (type 5) from 192.168.2.1:67 to 192.168.2.2:68 on interface eth2
client # [   13.890161] dhcpcd[762]: enp2s0: leased 192.168.2.2 for 7200 seconds
client # [   13.891467] dhcpcd[762]: enp2s0: adding route to 192.168.2.0/24
client # [   13.899669] dhcpcd[762]: enp2s0: adding default route via 192.168.2.1
router # [   14.188157] kea-dhcp6[815]: 2024-12-02 16:22:59.204 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48
router # [   14.192119] kea-dhcp6[815]: 2024-12-02 16:22:59.208 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: SOLICIT (type 1) received from fe80::5054:ff:fe12:101 to ff02::1:2 on interface eth1
router # [   14.203315] kea-dhcp6[815]: 2024-12-02 16:22:59.219 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: lease for address fd00:1234:5678:1::2 and iaid=1179905 will be advertised
client # [   14.664748] dhcpcd[762]: enp1s0: ADV fd00:1234:5678:1::2/128 from fe80::5054:ff:fe12:102
router # [   14.208942] kea-dhcp6[815]: 2024-12-02 16:22:59.225 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:101]:546 on interface eth1
client # [   15.147910] dhcpcd[762]: enp2s0: ADV fd00:1234:5678:2::2/128 from fe80::5054:ff:fe12:202
router # [   14.691908] kea-dhcp6[815]: 2024-12-02 16:22:59.707 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54
router # [   14.695520] kea-dhcp6[815]: 2024-12-02 16:22:59.707 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: SOLICIT (type 1) received from fe80::5054:ff:fe12:201 to ff02::1:2 on interface eth2
router # [   14.701095] kea-dhcp6[815]: 2024-12-02 16:22:59.708 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: lease for address fd00:1234:5678:2::2 and iaid=1180161 will be advertised
router # [   14.705372] kea-dhcp6[815]: 2024-12-02 16:22:59.708 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:201]:546 on interface eth2
router # [   18.542660] kea-dhcp6[815]: 2024-12-02 16:23:03.558 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48
router # [   18.546195] kea-dhcp6[815]: 2024-12-02 16:23:03.558 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: SOLICIT (type 1) received from fe80::5054:ff:fe12:101 to ff02::1:2 on interface eth1
router # [   18.550763] kea-dhcp6[815]: 2024-12-02 16:23:03.558 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: lease for address fd00:1234:5678:1::2 and iaid=1179905 will be advertised
router # [   18.555724] kea-dhcp6[815]: 2024-12-02 16:23:03.558 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:101]:546 on interface eth1
router # [   19.072829] kea-dhcp6[815]: 2024-12-02 16:23:04.088 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54
router # [   19.076262] kea-dhcp6[815]: 2024-12-02 16:23:04.088 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: SOLICIT (type 1) received from fe80::5054:ff:fe12:201 to ff02::1:2 on interface eth2
router # [   19.080718] kea-dhcp6[815]: 2024-12-02 16:23:04.089 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: lease for address fd00:1234:5678:2::2 and iaid=1180161 will be advertised
router # [   19.084959] kea-dhcp6[815]: 2024-12-02 16:23:04.089 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:201]:546 on interface eth2
client # [   25.590982] dhcpcd[762]: enp1s0: no global addresses for default route
client # [   25.665095] dhcpcd[762]: enp2s0: no global addresses for default route
router # [   27.734248] kea-dhcp6[815]: 2024-12-02 16:23:12.749 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48
router # [   27.737757] kea-dhcp6[815]: 2024-12-02 16:23:12.749 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: SOLICIT (type 1) received from fe80::5054:ff:fe12:101 to ff02::1:2 on interface eth1
router # [   27.742289] kea-dhcp6[815]: 2024-12-02 16:23:12.750 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: lease for address fd00:1234:5678:1::2 and iaid=1179905 will be advertised
router # [   27.747027] kea-dhcp6[815]: 2024-12-02 16:23:12.750 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:101]:546 on interface eth1
router # [   28.551919] kea-dhcp6[815]: 2024-12-02 16:23:13.567 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54
router # [   28.555563] kea-dhcp6[815]: 2024-12-02 16:23:13.567 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: SOLICIT (type 1) received from fe80::5054:ff:fe12:201 to ff02::1:2 on interface eth2
router # [   28.560239] kea-dhcp6[815]: 2024-12-02 16:23:13.567 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: lease for address fd00:1234:5678:2::2 and iaid=1180161 will be advertised
router # [   28.564433] kea-dhcp6[815]: 2024-12-02 16:23:13.568 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:201]:546 on interface eth2
router # [   47.510388] kea-dhcp6[815]: 2024-12-02 16:23:32.525 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54
router # [   47.514071] kea-dhcp6[815]: 2024-12-02 16:23:32.525 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: SOLICIT (type 1) received from fe80::5054:ff:fe12:201 to ff02::1:2 on interface eth2
router # [   47.518667] kea-dhcp6[815]: 2024-12-02 16:23:32.526 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: lease for address fd00:1234:5678:2::2 and iaid=1180161 will be advertised
router # [   47.523067] kea-dhcp6[815]: 2024-12-02 16:23:32.526 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:201]:546 on interface eth2
router # [   47.637313] kea-dhcp6[815]: 2024-12-02 16:23:32.652 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48
router # [   47.640769] kea-dhcp6[815]: 2024-12-02 16:23:32.653 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: SOLICIT (type 1) received from fe80::5054:ff:fe12:101 to ff02::1:2 on interface eth1
router # [   47.645251] kea-dhcp6[815]: 2024-12-02 16:23:32.653 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: lease for address fd00:1234:5678:1::2 and iaid=1179905 will be advertised
router # [   47.649644] kea-dhcp6[815]: 2024-12-02 16:23:32.653 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:101]:546 on interface eth1
router # [   85.446668] kea-dhcp6[815]: 2024-12-02 16:24:10.462 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54
router # [   85.450387] kea-dhcp6[815]: 2024-12-02 16:24:10.462 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: SOLICIT (type 1) received from fe80::5054:ff:fe12:201 to ff02::1:2 on interface eth2
router # [   85.454997] kea-dhcp6[815]: 2024-12-02 16:24:10.462 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: lease for address fd00:1234:5678:2::2 and iaid=1180161 will be advertised
router # [   85.459524] kea-dhcp6[815]: 2024-12-02 16:24:10.462 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0xeaeb54: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:201]:546 on interface eth2
router # [   87.763940] kea-dhcp6[815]: 2024-12-02 16:24:12.779 INFO  [kea-dhcp6.dhcp6/815.281473466429792] DHCP6_QUERY_LABEL received query: duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48
router # [   87.767583] kea-dhcp6[815]: 2024-12-02 16:24:12.779 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_RECEIVED duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: SOLICIT (type 1) received from fe80::5054:ff:fe12:101 to ff02::1:2 on interface eth1
router # [   87.772282] kea-dhcp6[815]: 2024-12-02 16:24:12.779 INFO  [kea-dhcp6.leases/815.281473466429792] DHCP6_LEASE_ADVERT duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: lease for address fd00:1234:5678:1::2 and iaid=1179905 will be advertised
router # [   87.776540] kea-dhcp6[815]: 2024-12-02 16:24:12.779 INFO  [kea-dhcp6.packets/815.281473466429792] DHCP6_PACKET_SEND duid=[00:01:00:01:2e:e0:9b:5d:52:54:00:12:01:01], [no hwaddr info], tid=0x7e4b48: trying to send packet ADVERTISE (type 2) from [ff02::1:2]:547 to [fe80::5054:ff:fe12:101]:546 on interface eth1
<..............................>
```
Full logs:
[aarch64.nixos.community.success.log](https://github.com/user-attachments/files/17981786/aarch64.nixos.community.success.log) [aarch64.nixos.community.error.log](https://github.com/user-attachments/files/17981788/aarch64.nixos.community.error.log)
