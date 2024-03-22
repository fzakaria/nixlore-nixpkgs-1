From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 22 Mar 2024 22:03:39 +0000
Message-ID: <282022.c2015999061@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#issuecomment-2015999061
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It brings me no pleasure to report that setting `gpt-auto` broke activation. When I booted my system that has the root detected through `systemd-gpt-auto-root`, it no longer updates `/etc` to reflect what's in the system closure.

```
$ journalctl -b -10 -u initrd-nixos-activation.service
Mar 22 09:37:40 localhost systemd[1]: initrd-nixos-activation.service: starting held back, waiting for: initrd-fs.target
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: AssertPathExists=/etc/initrd-release succeeded.
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Will spawn child (service_enter_start): /nix/store/57zdzvsd1wcsfxbdrkpdz7hx35jb0ds9-unit-script-initrd-nixos-activation-start/bin/initrd-nixos-activation-start
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Passing 0 fds to service
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: About to execute: /nix/store/57zdzvsd1wcsfxbdrkpdz7hx35jb0ds9-unit-script-initrd-nixos-activation-start/bin/initrd-nixos-activation-start
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Forked /nix/store/57zdzvsd1wcsfxbdrkpdz7hx35jb0ds9-unit-script-initrd-nixos-activation-start/bin/initrd-nixos-activation-start as 495
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Changed dead -> start
Mar 22 09:37:43 localhost systemd[1]: Starting NixOS Activation...
Mar 22 09:37:43 localhost (on-start)[495]: Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Mar 22 09:37:43 localhost (on-start)[495]: Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Mar 22 09:37:43 localhost initrd-nixos-activation-start[495]: booting system configuration /nix/store/bnrs9syvy2gz7pmy1r5dd4jip672srhh-nixos-system-zebul-24.05.20240321.b0c93fc
Mar 22 09:37:43 localhost initrd-nixos-activation-start[495]: running activation script...
Mar 22 09:37:43 localhost initrd-nixos-activation-start[526]: chmod: changing permissions of '/bin': Read-only file system
Mar 22 09:37:43 localhost initrd-nixos-activation-start[527]: ln: failed to create symbolic link '/bin/.sh.tmp': Read-only file system
Mar 22 09:37:43 localhost initrd-nixos-activation-start[528]: mv: cannot stat '/bin/.sh.tmp': No such file or directory
Mar 22 09:37:43 localhost initrd-nixos-activation-start[524]: Activation script snippet 'binsh' failed (1)
Mar 22 09:37:43 localhost initrd-nixos-activation-start[531]: write_file '/var/lib/nixos/.tempqKJuf' - sysopen: Read-only file system at /nix/store/38hbyd1gwyszqslh3wycv5ly03dr75gj-update-users-groups.pl line 23.
Mar 22 09:37:43 localhost initrd-nixos-activation-start[524]: Activation script snippet 'users' failed (30)
Mar 22 09:37:43 localhost initrd-nixos-activation-start[524]: setting up /etc...
Mar 22 09:37:43 localhost initrd-nixos-activation-start[534]: Died at /nix/store/rg5rf512szdxmnj9qal3wfdnpfsx38qi-setup-etc.pl line 27.
Mar 22 09:37:43 localhost initrd-nixos-activation-start[524]: Activation script snippet 'etc' failed (30)
Mar 22 09:37:43 localhost initrd-nixos-activation-start[562]: chmod: changing permissions of '/usr/bin': Read-only file system
Mar 22 09:37:43 localhost initrd-nixos-activation-start[563]: ln: failed to create symbolic link '/usr/bin/.env.tmp': Read-only file system
Mar 22 09:37:43 localhost initrd-nixos-activation-start[564]: mv: cannot stat '/usr/bin/.env.tmp': No such file or directory
Mar 22 09:37:43 localhost initrd-nixos-activation-start[524]: Activation script snippet 'usrbinenv' failed (1)
Mar 22 09:37:43 localhost initrd-nixos-activation-start[495]: /nix/store/bnrs9syvy2gz7pmy1r5dd4jip672srhh-nixos-system-zebul-24.05.20240321.b0c93fc/prepare-root: line 133: /etc/machine-id: Read-only file system
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Child 495 belongs to initrd-nixos-activation.service.
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Main process exited, code=exited, status=0/SUCCESS (success)
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Service will not restart (restart setting)
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Changed start -> dead
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Job 2 initrd-nixos-activation.service/start finished, result=done
Mar 22 09:37:43 localhost systemd[1]: Finished NixOS Activation.
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Consumed 119ms CPU time.
Mar 22 09:37:43 localhost systemd[1]: initrd-nixos-activation.service: Releasing resources...
Mar 22 09:37:48 zebul systemd[1]: initrd-nixos-activation.service: Collecting.
```
