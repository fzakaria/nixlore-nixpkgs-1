From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Fri, 23 Feb 2024 17:49:02 +0000
Message-ID: <290662.c1961748663@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1961748663
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dmesg output:
```
[  106.422522] usb 1-6: new full-speed USB device number 3 using xhci_hcd
[  106.725221] usb 1-6: New USB device found, idVendor=072f, idProduct=9000, bcdDevice= 1.00
[  106.725226] usb 1-6: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  106.725227] usb 1-6: Product: ACR38 USB Reader         
[  106.725229] usb 1-6: Manufacturer: ACS      
```
journald -u pcscd -e  :

⋉ journald
The program 'journald' is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixpkgs.

Or run it once with:
  nix-shell -p  --run 'journald ...'

journalctl  |grep pcsc 
```
⋉ journalctl  |grep pcsc
Feb 13 10:42:47 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 13 13:23:45 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 13 20:53:15 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: /run/host/run/pcscd/pcscd.comm
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: + container_socket=/run/pcscd/pcscd.comm
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: + '[' '!' -L /run/pcscd/pcscd.comm ']'
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: + rm -f /run/pcscd/pcscd.comm
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: ++ dirname /run/pcscd/pcscd.comm
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: + mkdir -p /run/pcscd
Feb 14 21:57:35 ulysses-desktop debian-latest[47066]: + ln -s /run/host/run/pcscd/pcscd.comm /run/pcscd/pcscd.comm
Feb 14 22:01:42 ulysses-desktop sudo[58548]:  ulysses : TTY=pts/0 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/nala install libpcsclite1
Feb 14 22:01:43 ulysses-desktop sudo[58554]:  ulysses : TTY=pts/0 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/nala install pcscd
Feb 14 22:01:44 ulysses-desktop sudo[58561]:  ulysses : TTY=pts/0 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/nala install pcsc-tools
Feb 14 22:04:53 ulysses-desktop sudo[62700]:  ulysses : TTY=pts/0 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/nala install libpcsclite1
Feb 14 22:04:55 ulysses-desktop sudo[62707]:  ulysses : TTY=pts/0 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/nala install pcscd
Feb 14 22:04:56 ulysses-desktop sudo[62715]:  ulysses : TTY=pts/0 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/nala install pcsc-tools
Feb 14 22:05:42 ulysses-desktop sudo[62793]:  ulysses : TTY=pts/0 ; PWD=/run/host/etc/nixos/scripts ; USER=root ; COMMAND=/usr/bin/apt install eid-mw eid-viewer firefox-esr libacsccid1 libccid libpcsclite1 pcscd pcsc-tools
Feb 15 01:01:15 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 15 10:17:43 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 15 13:01:05 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 15 23:42:03 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 16 19:17:06 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 16 19:17:49 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 16 19:37:22 ulysses-desktop debian-latest[9874]: /run/host/run/pcscd/pcscd.comm
Feb 16 19:37:22 ulysses-desktop debian-latest[9874]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 16 19:37:22 ulysses-desktop debian-latest[9874]: + container_socket=/run/pcscd/pcscd.comm
Feb 16 19:37:22 ulysses-desktop debian-latest[9874]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 16 19:45:26 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 16 19:46:08 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 17 00:18:48 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 17 10:36:58 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 17 17:10:03 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 17 21:16:27 ulysses-desktop debian-latest[10078]: /run/host/run/pcscd/pcscd.comm
Feb 17 21:16:27 ulysses-desktop debian-latest[10078]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 17 21:16:27 ulysses-desktop debian-latest[10078]: + container_socket=/run/pcscd/pcscd.comm
Feb 17 21:16:27 ulysses-desktop debian-latest[10078]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 17 23:41:39 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 19 16:19:49 ulysses-desktop debian-latest[8205]: /run/host/run/pcscd/pcscd.comm
Feb 19 16:19:49 ulysses-desktop debian-latest[8205]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 19 16:19:49 ulysses-desktop debian-latest[8205]: + container_socket=/run/pcscd/pcscd.comm
Feb 19 16:19:49 ulysses-desktop debian-latest[8205]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 19 16:23:50 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 19 16:32:00 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 19 18:34:18 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 19 18:41:56 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 19 18:49:26 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 19 19:01:16 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 19 20:38:36 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 20 00:01:41 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 22 16:28:48 ulysses-desktop debian-latest[26041]: /run/host/run/pcscd/pcscd.comm
Feb 22 16:28:48 ulysses-desktop debian-latest[26041]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 22 16:28:48 ulysses-desktop debian-latest[26041]: + container_socket=/run/pcscd/pcscd.comm
Feb 22 16:28:48 ulysses-desktop debian-latest[26041]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 22 16:41:05 ulysses-desktop pcscd[29792]: debuglog.c:394:DebugLogSetLevel() debug level=debug
Feb 22 16:41:47 ulysses-desktop pcscd[29976]: debuglog.c:394:DebugLogSetLevel() debug level=debug
Feb 22 16:41:53 ulysses-desktop pcscd[30254]: debuglog.c:394:DebugLogSetLevel() debug level=debug
Feb 22 16:42:22 ulysses-desktop sudo[30371]: ulysses : TTY=/dev/pts/3 ; PWD=/nix/store/b83wld13z1vixggrdsdlksd9m1xidc9i-user-environment/bin ; USER=root ; COMMAND=/nix/store/b83wld13z1vixggrdsdlksd9m1xidc9i-user-environment/bin/pcscd -a -d -f
Feb 22 16:42:22 ulysses-desktop pcscd[30380]: debuglog.c:394:DebugLogSetLevel() debug level=debug
Feb 22 17:01:03 ulysses-desktop sudo[41488]:  ulysses : TTY=pts/4 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/apt install libpcsclite1
Feb 22 17:01:17 ulysses-desktop sudo[41579]:  ulysses : TTY=pts/4 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/apt install pcscd
Feb 22 17:01:17 ulysses-desktop sudo[41585]:  ulysses : TTY=pts/4 ; PWD=/tmp ; USER=root ; ENV=DEBIAN_FRONTEND=noninteractive ; COMMAND=/usr/bin/apt install pcsc-tools
Feb 22 17:04:31 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 22 17:07:35 ulysses-desktop debian-latest[5004]: /run/host/run/pcscd/pcscd.comm
Feb 22 17:07:35 ulysses-desktop debian-latest[5004]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 22 17:07:35 ulysses-desktop debian-latest[5004]: + container_socket=/run/pcscd/pcscd.comm
Feb 22 17:07:35 ulysses-desktop debian-latest[5004]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 22 17:10:48 ulysses-desktop systemd[1]: pcscd.service: Deactivated successfully.
Feb 22 17:12:41 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 22 17:14:30 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 22 17:16:20 ulysses-desktop debian-latest[3896]: /run/host/run/pcscd/pcscd.comm
Feb 22 17:16:20 ulysses-desktop debian-latest[3896]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 22 17:16:20 ulysses-desktop debian-latest[3896]: + container_socket=/run/pcscd/pcscd.comm
Feb 22 17:16:20 ulysses-desktop debian-latest[3896]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 22 17:17:37 ulysses-desktop systemd[1]: pcscd.service: Deactivated successfully.
Feb 22 17:41:23 ulysses-desktop systemd[1]: pcscd.service: Deactivated successfully.
Feb 22 17:52:40 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
Feb 22 20:56:39 ulysses-desktop debian-latest[9872]: /run/host/run/pcscd/pcscd.comm
Feb 22 20:56:39 ulysses-desktop debian-latest[9872]: ++ printf %s /run/host/run/pcscd/pcscd.comm
Feb 22 20:56:39 ulysses-desktop debian-latest[9872]: + container_socket=/run/pcscd/pcscd.comm
Feb 22 20:56:39 ulysses-desktop debian-latest[9872]: + '[' '!' -S /run/pcscd/pcscd.comm ']'
Feb 22 20:57:50 ulysses-desktop systemd[1]: pcscd.service: Deactivated successfully.
Feb 22 22:00:18 ulysses-desktop systemd[1]: pcscd.socket: Deactivated successfully.
```
