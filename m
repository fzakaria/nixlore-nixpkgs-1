From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Thu, 06 Mar 2025 12:11:05 +0000
Message-ID: <386060.c2703671831@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2703671831
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I ran AA test again and it passed that specific sub test, but now failed on a different one:
```
subtest: containers stop with incus-startup.service
machine: must succeed: incus info container-systemd1 | grep 'PID'
(finished: must succeed: incus info container-systemd1 | grep 'PID', in 0.36 seconds)
machine: must succeed: ps 5006
(finished: must succeed: ps 5006, in 0.20 seconds)
machine: must succeed: systemctl stop incus-startup.service
machine # [  210.055861] systemd[1]: Stopping Incus Instances Startup/Shutdown...
machine # [  210.627582] incusd[5446]: time="2025-03-06T12:06:53Z" level=warning msg="Failed shutting down instance, forcefully stopping" err="Instance is busy running a \"update\" operation" instance=container-systemd1 project=default
machine # [  210.651829] incusd[5446]: time="2025-03-06T12:06:53Z" level=warning msg="Failed forcefully stopping instance" err="Instance is busy running a \"update\" operation" instance=container-systemd1 project=default
machine # [  210.783793] incus-preseed-start[5535]: Error: Failed to update profile "default": The following instances failed to update (profile change still saved):
machine # [  210.791654] incus-preseed-start[5535]:  - Project: default, Instance: container-systemd2: Failed to create instance update operation: Instance is busy running a "stop" operation
machine # [  210.821691] systemd[1]: incus-preseed.service: Main process exited, code=exited, status=1/FAILURE
machine # [  210.842782] systemd[1]: incus-preseed.service: Failed with result 'exit-code'.
machine # [  210.853898] systemd[1]: Failed to start Incus initialization with preseed file.
machine # [  211.939745] veth0741ff3a: renamed from physfyZy6R
machine # [  211.948626] incusbr0: port 2(veth338bbc2f) entered disabled state
machine # [  211.357546] dhcpcd[749]: veth338bbc2f: carrier lost
machine # [  211.689915] dhcpcd[749]: veth338bbc2f: deleting route to 169.254.0.0/16
machine # [  211.896885] (udev-worker)[5598]: Network interface NamePolicy= disabled on kernel command line.
machine # [  211.972518] (udev-worker)[5598]: physfyZy6R: Process '/nix/store/4k90qpzh1a4sldhnf7cxwkm9c0agq4fp-bash-interactive-5.2p37/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/physfyZy6R/use_tempaddr'' failed with exit code 1.
machine # [  212.924978] veth338bbc2f: left allmulticast mode
machine # [  212.932694] veth338bbc2f: left promiscuous mode
machine # [  212.939616] incusbr0: port 2(veth338bbc2f) entered disabled state
machine # [  212.734620] dhcpcd[749]: dhcpcd_prestartinterface: No such device
machine # [  212.738740] dhcpcd[749]: veth0741ff3a: waiting for carrier
machine # [  212.745666] dhcpcd[749]: veth338bbc2f: removing interface
machine # [  213.122908] dhcpcd[749]: veth0741ff3a: removing interface
machine # [  214.658502] audit: type=1400 audit(1741262816.543:29): apparmor="STATUS" operation="profile_remove" profile="unconfined" name="incus-container-systemd2_</var/lib/incus>" pid=5655 comm="apparmor_parser"
machine # [  214.814538] veth4fab0c49: left allmulticast mode
machine # [  214.817911] veth4fab0c49: left promiscuous mode
machine # [  214.821499] incusbr0: port 1(veth4fab0c49) entered disabled state
machine # [  214.243739] dnsmasq[5515]: error binding DHCP socket to device incusbr0
machine # [  214.249759] dnsmasq-dhcp[5515]: router advertisement on fd42:ee43:56f:b7a7::,
machine # [  215.771938] audit: type=1400 audit(1741262817.657:30): apparmor="STATUS" operation="profile_remove" profile="unconfined" name="incus_dnsmasq-incusbr0_</var/lib/incus>" pid=5663 comm="apparmor_parser"
machine # [  215.516855] systemd[1]: incus-startup.service: Deactivated successfully.
machine # [  215.528856] systemd[1]: Stopped Incus Instances Startup/Shutdown.
machine # [  215.535649] systemd[1]: incus.service: Deactivated successfully.
machine # [  215.542903] systemd[1]: incus.service: Unit process 4975 (lxcfs) remains running after unit stopped.
machine # [  215.552875] systemd[1]: incus.service: Consumed 4.237s CPU time, 1.6G memory peak, 3M read from disk, 4M written to disk, 808B incoming IP traffic, 891B outgoing IP traffic.
(finished: must succeed: systemctl stop incus-startup.service, in 5.77 seconds)
machine: waiting for failure: ps 5006
Test "containers stop with incus-startup.service" failed with error: "action timed out after 120 seconds"
```
