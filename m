From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] lima: 1.0.7 -> 1.1.1 with extracting lima-additional-guestagents
Date: Sun, 08 Jun 2025 19:21:29 +0000
Message-ID: <415093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Background: https://github.com/NixOS/nixpkgs/pull/409399#discussion_r2100715385
- Closes: #409399
- upstream tracker issue: https://github.com/lima-vm/lima/issues/3563
- Diff: https://github.com/lima-vm/lima/compare/v1.0.7...v1.1.1

Lima recommends extracting guest agents from its main package starting with version 1.1.0.

~I initially thought adding `withAdditionalGuestAgent` inputs or a `limaMinimal` package would help maintain backward compatibility in nixpkgs. However, I agree with the upstream decision to reduce the main package size. For example, the build time for the lima package on my machine decreased from 5.5 minutes to 1.5 minutes. Also, continuing to depend on deprecated make tasks makes future maintenance difficult.~

Simply extracting `lima-additional-guestagents` doesn't enable its functions in `limactl`. To address this, I've added a `withAdditionalGuestAgents` input, which creates symlinks for the new package.

Most Lima users are on macOS, but I primarily use Lima on NixOS and don't personally need these additional agents. Therefore, I'd greatly appreciate testing and feedback from macOS users and those running guest VMs with different architectures than their host.

`tree` result diff of `lima` package on x86_64-linux
```diff
--- /lima-1.0.7-binaries-task  2025-06-09 12:06:11.599635028 +0900
+++ /lima-1.1.1-native-task  2025-06-09 12:06:11.599635028 +0900
@@ -11,27 +11,45 @@
     ├── bash-completion
     │   ├── completions
     │       ├── limactl.bash
-    ├── doc
-    │   ├── lima
-    │       ├── LICENSE
-    │       ├── MAINTAINERS.md
-    │       ├── README.md
-    │       ├── ROADMAP.md
-    │       ├── SECURITY.md
-    │       ├── VERSION
-    │       ├── templates -> ../../lima/templates
     ├── fish
     │   ├── vendor_completions.d
     │       ├── limactl.fish
     ├── lima
-    │   ├── lima-guestagent.Linux-aarch64
-    │   ├── lima-guestagent.Linux-armv7l
-    │   ├── lima-guestagent.Linux-riscv64
-    │   ├── lima-guestagent.Linux-x86_64
+    │   ├── lima-guestagent.Linux-x86_64.gz
     │   ├── templates
     │       ├── README.md
+    │       ├── _default
+    │       │   ├── mounts.yaml
+    │       ├── _images
+    │       │   ├── almalinux-8.yaml
+    │       │   ├── almalinux-9.yaml
+    │       │   ├── almalinux-kitten-10.yaml
+    │       │   ├── alpine-iso.yaml
+    │       │   ├── alpine.yaml
+    │       │   ├── archlinux.yaml
+    │       │   ├── centos-stream-10.yaml
+    │       │   ├── centos-stream-9.yaml
+    │       │   ├── debian-11.yaml
+    │       │   ├── debian-12.yaml
+    │       │   ├── fedora-41.yaml
+    │       │   ├── fedora-42.yaml
+    │       │   ├── fedora.yaml
+    │       │   ├── opensuse-leap.yaml
+    │       │   ├── oraclelinux-8.yaml
+    │       │   ├── oraclelinux-9.yaml
+    │       │   ├── rocky-8.yaml
+    │       │   ├── rocky-9.yaml
+    │       │   ├── ubuntu-20.04.yaml
+    │       │   ├── ubuntu-22.04.yaml
+    │       │   ├── ubuntu-24.04.yaml
+    │       │   ├── ubuntu-24.10.yaml
+    │       │   ├── ubuntu-25.04.yaml
+    │       │   ├── ubuntu-lts.yaml
+    │       │   ├── ubuntu.yaml
     │       ├── almalinux-8.yaml
     │       ├── almalinux-9.yaml
+    │       ├── almalinux-kitten-10.yaml
+    │       ├── almalinux-kitten.yaml
     │       ├── almalinux.yaml
     │       ├── alpine-iso.yaml
     │       ├── alpine.yaml
@@ -50,6 +68,7 @@
     │       ├── docker.yaml
     │       ├── experimental
     │       │   ├── alsa.yaml
+    │       │   ├── debian-sid.yaml
     │       │   ├── gentoo.yaml
     │       │   ├── opensuse-tumbleweed.yaml
     │       │   ├── rke2.yaml
@@ -57,9 +76,12 @@
     │       │   ├── vnc.yaml
     │       │   ├── wsl2.yaml
     │       ├── faasd.yaml
+    │       ├── fedora-41.yaml
+    │       ├── fedora-42.yaml
     │       ├── fedora.yaml
     │       ├── k3s.yaml
     │       ├── k8s.yaml
+    │       ├── linuxbrew.yaml
     │       ├── opensuse-leap.yaml
     │       ├── opensuse.yaml
     │       ├── oraclelinux-8.yaml
@@ -74,10 +96,11 @@
     │       ├── ubuntu-22.04.yaml
     │       ├── ubuntu-24.04.yaml
     │       ├── ubuntu-24.10.yaml
+    │       ├── ubuntu-25.04.yaml
     │       ├── ubuntu-lts.yaml
     │       ├── ubuntu.yaml
     ├── zsh
         ├── site-functions
             ├── _limactl
 
-15 directories, 66 files
+14 directories, 90 files
```
---

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415093
base-commit: e6ce7fc6866579f58e0bbbe85ed0b616a9f1a21c
