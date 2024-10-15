From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/49] openssh: Limit capabilities of the sshd service
Date: Tue, 15 Oct 2024 06:52:19 +0000
Message-ID: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-analyze security sshd` with default settings currently summarises as follows:

> Overall exposure level for sshd.service: 9.6 UNSAFE 😨"

This PR moves that up to "5.3 MEDIUM :-|".

---

To do:

- `RootDirectory=/RootImage=` Service runs within the host's root directory 0.1
- `SupplementaryGroups=` Service runs as root, option does not matter
- `RemoveIPC=` Service runs as root, option does not apply
- `User=/DynamicUser=` Service runs as root user
- `NoNewPrivileges=` Service processes may acquire new privileges
- `PrivateDevices=` Service potentially has access to hardware devices
- `ProtectClock=` Service may write to the hardware clock or system clock
- `ProtectKernelLogs=` Service may read from or write to the kernel log ring buffer
- `ProtectControlGroups=` Service may modify the control group file system
- `ProtectKernelModules=` Service may load or read kernel modules
- `PrivateMounts=` Service may install system mounts
- `MemoryDenyWriteExecute=` Service may create writable executable memory mappings
- `RestrictSUIDSGID=` Service may create SUID/SGID files
- `ProtectHostname=` Service may change system host/domainname
- `ProtectKernelTunables=` Service may alter kernel tunables
- `RestrictAddressFamilies=`~AF_UNIX Service may allocate local sockets
- `RestrictAddressFamilies=`~… Service may allocate exotic sockets
- `RestrictAddressFamilies=`~AF_(INET|INET6) Service may allocate Internet sockets
- `RestrictRealtime=` Service may acquire realtime scheduling
- `DeviceAllow=` Service has no device ACL
- `ProtectSystem=` Service has full access to the OS file hierarchy
- `ProtectProc=` Service has full access to process tree (/proc hidepid=)
- `ProcSubset=` Service has full access to non-process /proc files (/proc subset=)
- `ProtectHome=` Service has full access to home directories
- `CapabilityBoundingSet=~CAP_NET_(BIND_SERVICE|BROADCAST|RAW)` Service has elevated networking privileges
- `PrivateNetwork=` Service has access to the host's network
- `PrivateUsers=` Service has access to other users
- `PrivateTmp=` Service has access to other software's temporary files
- `IPAddressDeny=` Service does not define an IP address allow list
- `UMask=` Files created by service are world-readable by default

---

Recommended settings which are *not* part of this PR because they broke `nix-build -A nixosTests.openssh`:

- `CapabilityBoundingSet=~CAP_SETGID` caused sshd-session to fail with "fatal: setgroups: Operation not permitted [preauth]"
- `CapabilityBoundingSet=~CAP_SETUID` caused sshd-session to fail with "fatal: setresuid 997: Operation not permitted [preauth]"
- `CapabilityBoundingSet=~CAP_SYS_CHROOT` caused sshd-session to fail with 'fatal: chroot("/var/empty"): Operation not permitted [preauth]'
- `SystemCallFilter=~@mount` caused sshd-session to dump core:

   ```
   Module libaudit.so.1 without build-id.
   Module libz.so.1 without build-id.
   Module libldns.so.3 without build-id.
   Module libpam.so.0 without build-id.
   Module sshd-session without build-id.
   Stack trace of thread 1138:
   #0  0x00007f5bfbe8a65b chroot (libc.so.6 + 0x10465b)
   #1  0x0000562a749df5b5 main (sshd-session + 0xe5b5)
   #2  0x00007f5bfbdb027e __libc_start_call_main (libc.so.6 + 0x2a27e)
   #3  0x00007f5bfbdb0339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
   #4  0x0000562a749dff55 _start (sshd-session + 0xef55)
   ELF object binary architecture: AMD x86-64
   ```
- `SystemCallFilter=~@privileged` caused sshd to dump core:

   ```
   Module libaudit.so.1 without build-id.
   Module libz.so.1 without build-id.
   Module libldns.so.3 without build-id.
   Module libpam.so.0 without build-id.
   Module sshd without build-id.
   Stack trace of thread 1209:
   #0  0x00007f5ee13bbbc8 setgroups (libc.so.6 + 0xf6bc8)
   #1  0x0000561ac714b8dd main (sshd + 0xa8dd)
   #2  0x00007f5ee12ef27e __libc_start_call_main (libc.so.6 + 0x2a27e)
   #3  0x00007f5ee12ef339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
   #4  0x0000561ac714eb55 _start (sshd + 0xdb55)
   ELF object binary architecture: AMD x86-64
   ```
- `SystemCallFilter=~@resources` caused sshd-session to dump core:

   ```
   Module pam_warn.so without build-id.
   Module pam_limits.so without build-id.
   Module libcap.so.2 without build-id.
   Module libpam_misc.so.0 without build-id.
   Module pam_loginuid.so without build-id.
   Module pam_env.so without build-id.
   Module pam_deny.so without build-id.
   Module libcrypt.so.2 without build-id.
   Module pam_unix.so without build-id.
   Module libaudit.so.1 without build-id.
   Module libz.so.1 without build-id.
   Module libldns.so.3 without build-id.
   Module libpam.so.0 without build-id.
   Module sshd-session without build-id.
   Stack trace of thread 1148:
   #0  0x00007f4d5fed448b setpriority (libc.so.6 + 0x10448b)
   #1  0x00007f4d5fa8efc4 pam_sm_open_session (pam_limits.so + 0x3fc4)
   #2  0x00007f4d605dce5b _pam_dispatch (libpam.so.0 + 0x3e5b)
   #3  0x0000559f87974f5c do_pam_session (sshd-session + 0x3bf5c)
   #4  0x0000559f87947ee4 main (sshd-session + 0xeee4)
   #5  0x00007f4d5fdfa27e __libc_start_call_main (libc.so.6 + 0x2a27e)
   #6  0x00007f4d5fdfa339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
   #7  0x0000559f87947f55 _start (sshd-session + 0xef55)
   ELF object binary architecture: AMD x86-64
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
GitHub: https://github.com/NixOS/nixpkgs/pull/348701
base-commit: 82eb8a8f8d6c353aa414e14f3f78b3df09755ae8
