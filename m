From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Thu, 26 Sep 2024 06:19:57 +0000
Message-ID: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Added the option `services.caddy.openFirewall`. Fixes #338015

Maybe it would be a good idea to trigger a backport for 24.05 as well?

I ran the test `nix-build -A nixosTests.caddy` in a virtual NixOS machine on my Mac and got the following error. My assumption is that this is caused by some networking issues due to the nested VMs.
```txt
error: builder for '/nix/store/1b7bgcx2xf84i3aq8abgbbrrn3mwpmsd-vm-test-run-caddy.drv' failed with exit code 1;
       last 25 log lines:
       > webserver: waiting for TCP port 80 on localhost
       > webserver # Connection to localhost (::1) 80 port [tcp/http] succeeded!
       > (finished: waiting for TCP port 80 on localhost, in 1.91 seconds)
       > subtest: config is reloaded on nixos-rebuild switch
       > webserver: must succeed: /nix/store/83r48jqiag13psakxg142mnyr8jvm9mx-nixos-system-webserver-test/specialisation/config-reload/bin/switch-to-configuration test >&2
       > webserver # [  266.468913] nixos[1038]: switching to system configuration /nix/store/k19q5gmd8f0kxdavbmsvqkw4wahbgw2j-nixos-system-webserver-test
       > webserver # [  266.556710] systemd[1]: Stopped target Local File Systems.
       > webserver # [  266.659840] systemd[1]: Stopped target Remote File Systems.
       > webserver # activating the configuration...
       > webserver # setting up /etc...
       > webserver # [  295.540848] systemd[1]: Reload requested from client PID 1038 ('.switch-to-conf') (unit backdoor.service)...
       > webserver # [  295.588781] systemd[1]: Reloading...
       > webserver # restarting sysinit-reactivation.target
       > webserver # Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
       > webserver # Error: Failed to get unit caddy.service
       > webserver # 
       > webserver # Caused by:
       > webserver #     Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
       > webserver: output:
       > Test "config is reloaded on nixos-rebuild switch" failed with error: "command `/nix/store/83r48jqiag13psakxg142mnyr8jvm9mx-nixos-system-webserver-test/specialisation/config-reload/bin/switch-to-configuration test >&2` failed (exit code 1)"
       > cleanup
       > kill machine (pid 10)
       > qemu-kvm: terminating on signal 15 from pid 7 (/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12)
       > (finished: cleanup, in 0.01 seconds)
       > kill vlan (pid 8)
       For full logs, run 'nix log /nix/store/1b7bgcx2xf84i3aq8abgbbrrn3mwpmsd-vm-test-run-caddy.drv'.
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344586
base-commit: 383977f448fcc8ee2b56c9668765243ac175c33e
