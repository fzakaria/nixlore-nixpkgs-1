From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Fri, 07 Mar 2025 12:14:30 +0000
Message-ID: <386060.c2706302546@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2706302546
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did another run when I booted up the computer, and it clears for all tests (there is `apparmor="STATUS"` log which indicates that AA is enabled):
```
machine: must succeed: systemctl start incus-startup.service
machine # [   82.659328] systemd[1]: Starting Incus Instances Startup/Shutdown...
machine # [   83.276376] systemd[1]: Starting Incus Container and Virtual Machine Management Daemon...
machine # [   85.012275] audit: type=1400 audit(1741349261.921:32): apparmor="STATUS" operation="profile_load" profile="unconfined" name="incus_dnsmasq-incusbr0_</var/lib/incus>" pid=5911 comm="apparmor_parser"
machine # [   84.736851] dnsmasq[5912]: started, version 2.90 cachesize 150
machine # [   84.737816] dnsmasq[5912]: compile time options: IPv6 GNU-getopt DBus no-UBus no-i18n IDN DHCP DHCPv6 no-Lua TFTP conntrack ipset nftset auth cryptohash DNSSEC loop-detect inotify dumpfile
machine # [   84.739457] dnsmasq-dhcp[5912]: DHCP, IP range 10.0.10.2 -- 10.0.10.254, lease time 1h
machine # [   84.740723] dnsmasq-dhcp[5912]: DHCPv6 stateless on incusbr0
machine # [   84.742277] dnsmasq-dhcp[5912]: DHCPv4-derived IPv6 names on incusbr0
machine # [   84.743588] dnsmasq-dhcp[5912]: router advertisement on incusbr0
machine # [   84.745450] dnsmasq-dhcp[5912]: DHCPv6 stateless on fd42:e911:e611:7bc9::, constructed for incusbr0
machine # [   84.747236] dnsmasq-dhcp[5912]: DHCPv4-derived IPv6 names on fd42:e911:e611:7bc9::, constructed for incusbr0
machine # [   84.748906] dnsmasq-dhcp[5912]: router advertisement on fd42:e911:e611:7bc9::, constructed for incusbr0
machine # [   84.750901] dnsmasq-dhcp[5912]: IPv6 router advertisement enabled
machine # [   84.754493] dnsmasq-dhcp[5912]: DHCP, sockets bound exclusively to interface incusbr0
machine # [   84.756412] dnsmasq[5912]: using only locally-known addresses for incus
machine # [   84.758261] dnsmasq[5912]: reading /etc/resolv.conf
machine # [   84.759773] dnsmasq[5912]: using nameserver 10.0.2.3#53
machine # [   84.761661] dnsmasq[5912]: using only locally-known addresses for incus
machine # [   84.770627] dnsmasq[5912]: read /etc/hosts - 5 names
machine # [   84.771552] dnsmasq-dhcp[5912]: read /var/lib/incus/networks/incusbr0/dnsmasq.hosts/container-systemd1.eth0
machine # [   84.773279] dnsmasq-dhcp[5912]: read /var/lib/incus/networks/incusbr0/dnsmasq.hosts/container-systemd2.eth0
machine # [   85.360669] systemd[1]: Finished Incus Instances Startup/Shutdown.
(finished: must succeed: systemctl start incus-startup.service, in 2.75 seconds)
(finished: subtest: containers stop with incus-startup.service, in 5.37 seconds)
(finished: subtest: container remains running when softDaemonRestart is enabled and service is stopped, in 8.48 seconds)
machine: must succeed: incus list --format json --all-projects
machine # [   85.468658] incusd[5857]: time="2025-03-07T12:07:42Z" level=warning msg="Failed to update instance types: Get \"https://images.linuxcontainers.org/meta/instance-types/.yaml\": lookup images.linuxcontainers.org: no such host"
machine # [   85.474883] incusd[5857]: time="2025-03-07T12:07:42Z" level=error msg="Failed updating instance types" err="Get \"https://images.linuxcontainers.org/meta/instance-types/.yaml\": lookup images.linuxcontainers.org: no such host"
(finished: must succeed: incus list --format json --all-projects, in 0.12 seconds)
subtest: Stopping all running instances
(finished: subtest: Stopping all running instances, in 0.00 seconds)
(finished: run the VM test script, in 86.92 seconds)
machine # [   85.998281] incusbr0: port 1(vethb310388f) entered blocking state
machine # [   86.001698] incusbr0: port 1(vethb310388f) entered disabled state
machine # [   86.003758] vethb310388f: entered allmulticast mode
machine # [   86.006706] vethb310388f: entered promiscuous mode
machine # [   85.644512] dhcpcd[758]: vethb310388f: waiting for carrier
test script finished in 87.05s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
/nix/store/aw99v6lf37yjzys9j4cxs9hwksz7gdq7-vm-test-run-incus
```
So I can only think something on my computer is causing the issue. I am using a virtual machine as my primary PC so might be some nested virtualization qwirks.

Probably worth for reviewing again?
