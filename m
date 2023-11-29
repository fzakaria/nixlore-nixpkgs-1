From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] 23.11 release notes: distribute "nixpkgs internals" into breaking changes and other notable changes
Date: Wed, 29 Nov 2023 16:10:38 +0000
Message-ID: <270967.patch.0fc9c809bfa6@nixpkgs.nixlore.dev>
In-Reply-To: <270967@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967/commits/0fc9c809bfa6f04c9f7d953afa0c7325870da5b9
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   | 129 ++++++++----------
 1 file changed, 60 insertions(+), 69 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 9a9d0fdee79e..d2dece0be4d4 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -20,12 +20,10 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   - [Breaking Changes](#sec-release-23.11-nixos-breaking-changes)
   - [New Services](#sec-release-23.11-nixos-new-services)
   - [Other Notable Changes](#sec-release-23.11-nixos-notable-changes)
-- [Nixpkgs](#sec-release-23.11-nixpkgs)
-  - [Nixpkgs Library Changes](#sec-release-23.11-nixpkgs-lib)
-    - [Breaking Changes](#sec-release-23.11-lib-breaking)
-    - [Additions and Improvements](#sec-release-23.11-lib-additions-improvements)
-    - [Deprecations](#sec-release-23.11-lib-deprecations)
-  - [Nixpkgs Internals](#sec-release-23.11-nixpkgs-internals)
+- [Nixpkgs Library Changes](#sec-release-23.11-nixpkgs-lib)
+  - [Breaking Changes](#sec-release-23.11-lib-breaking)
+  - [Additions and Improvements](#sec-release-23.11-lib-additions-improvements)
+  - [Deprecations](#sec-release-23.11-lib-deprecations)
 
 ## NixOS {#sec-release-23.11-nixos}
 
@@ -879,6 +877,41 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
 - `zfs` was updated from v2.1.x to v2.2.0, [enabling newer kernel support and
   adding new features](https://github.com/openzfs/zfs/releases/tag/zfs-2.2.0).
 
+- The use of `sourceRoot = "source";`, `sourceRoot = "source/subdir";`, and
+  similar lines in package derivations using the default `unpackPhase` is
+  deprecated as it requires `unpackPhase` to always produce a directory named
+  "source". Use `sourceRoot = src.name`, `sourceRoot = "${src.name}/subdir";`,
+  or `setSourceRoot = "sourceRoot=$(echo */subdir)";` or similar instead.
+
+- The `django` alias in the python package set was upgraded to Django v4.x.
+  Applications that consume Django should always pin their python environment
+  to a compatible major version, so they can move at their own pace.
+
+  ```nix
+  python = python3.override {
+    packageOverrides = self: super: {
+      django = super.django_3;
+    };
+  };
+  ```
+
+- The `qemu-vm.nix` module by default now identifies block devices via
+  persistent names available in `/dev/disk/by-*`. Because the rootDevice is
+  identified by its filesystem label, it needs to be formatted before the VM is
+  started. The functionality of automatically formatting the rootDevice in the
+  initrd is removed from the QEMU module. However, for tests that depend on
+  this functionality, a test utility for the scripted initrd is added
+  (`nixos/tests/common/auto-format-root-device.nix`). To use this in a NixOS
+  test, import the module, e.g. `imports = [
+  ./common/auto-format-root-device.nix ];` When you use the systemd initrd, you
+  can automatically format the root device by setting
+  `virtualisation.fileSystems."/".autoFormat = true;`.
+
+- The `electron` packages places its application files in
+  `$out/libexec/electron` instead of `$out/lib/electron` now. Packages using
+  electron-builder will fail to build and need to be adjusted by changing `lib`
+  to `libexec`.
+
 ### New Services {#sec-release-23.11-nixos-new-services}
 
 - [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server
@@ -1261,12 +1294,28 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
 
 [`sudo-rs`]: https://github.com/memorysafety/sudo-rs/
 
-## nixpkgs {#sec-release-23.11-nixpkgs}
+- There is a new NixOS option when writing NixOS tests
+  `testing.initrdBackdoor`, that enables `backdoor.service` in initrd. Requires
+  `boot.initrd.systemd.enable` to be enabled. Boot will pause in Stage 1 at
+  `initrd.target`, and will listen for commands from the `Machine` python
+  interface, just like Stage 2 normally does. This enables commands to be sent
+  to test and debug Stage 1. Use `machine.switch_root()` to leave Stage 1 and
+  proceed to Stage 2.
 
+- The Linux kernel module `msr` (refer to
+  [`msr(4)`](https://man7.org/linux/man-pages/man4/msr.4.html)), which provides
+  an interface to read and write the model-specific registers (MSRs) of an x86
+  CPU, can now be configured via `hardware.cpu.x86.msr`.
 
-### Nixpkgs Library Changes {#sec-release-23.11-nixpkgs-lib}
+- The `qemu-vm.nix` module now supports disabling overriding `fileSystems` with
+  `virtualisation.fileSystems`. This enables the user to boot VMs from
+  "external" disk images not created by the qemu-vm module. You can stop the
+  qemu-vm module from overriding `fileSystems` by setting
+  `virtualisation.fileSystems = lib.mkForce { };`.
+
+## Nixpkgs Library Changes {#sec-release-23.11-nixpkgs-lib}
 
-#### Breaking Changes {#sec-release-23.11-lib-breaking}
+### Breaking Changes {#sec-release-23.11-lib-breaking}
 
 - [`lib.lists.foldl'`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.lists.foldl-prime)
   now always evaluates the initial accumulator argument first. If you depend on
@@ -1281,7 +1330,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   `lib.options.literalDocBook` has been removed after deprecation in 22.11.
 - `lib.types.string` is now fully deprecated and gives a warning when used.
 
-#### Additions and Improvements {#sec-release-23.11-lib-additions-improvements}
+### Additions and Improvements {#sec-release-23.11-lib-additions-improvements}
 
 - [`lib.fileset`](https://nixos.org/manual/nixpkgs/unstable#sec-functions-library-fileset):
   A new sub-library to select local files to use for sources, designed to be
@@ -1364,68 +1413,10 @@ Module system:
   is the same but for option _definitions_.
 - Improved error message for option declarations missing `mkOption`
 
-#### Deprecations {#sec-release-23.11-lib-deprecations}
+### Deprecations {#sec-release-23.11-lib-deprecations}
 
 - `lib.meta.getExe pkg` (also available as `lib.getExe`) now gives a warning if
   `pkg.meta.mainProgram` is not set, but it continues to default to the
   derivation name. Nixpkgs accepts PRs that set `meta.mainProgram` on packages
   where it makes sense. Use `lib.getExe' pkg "some-command"` to avoid the
   warning and/or select a different executable.
-
-### Nixpkgs Internals {#sec-release-23.11-nixpkgs-internals}
-
-- The use of `sourceRoot = "source";`, `sourceRoot = "source/subdir";`, and
-  similar lines in package derivations using the default `unpackPhase` is
-  deprecated as it requires `unpackPhase` to always produce a directory named
-  "source". Use `sourceRoot = src.name`, `sourceRoot = "${src.name}/subdir";`,
-  or `setSourceRoot = "sourceRoot=$(echo */subdir)";` or similar instead.
-
-- The `django` alias in the python package set was upgraded to Django v4.x.
-  Applications that consume Django should always pin their python environment
-  to a compatible major version, so they can move at their own pace.
-
-  ```nix
-  python = python3.override {
-    packageOverrides = self: super: {
-      django = super.django_3;
-    };
-  };
-  ```
-
-- The `qemu-vm.nix` module by default now identifies block devices via
-  persistent names available in `/dev/disk/by-*`. Because the rootDevice is
-  identified by its filesystem label, it needs to be formatted before the VM is
-  started. The functionality of automatically formatting the rootDevice in the
-  initrd is removed from the QEMU module. However, for tests that depend on
-  this functionality, a test utility for the scripted initrd is added
-  (`nixos/tests/common/auto-format-root-device.nix`). To use this in a NixOS
-  test, import the module, e.g. `imports = [
-  ./common/auto-format-root-device.nix ];` When you use the systemd initrd, you
-  can automatically format the root device by setting
-  `virtualisation.fileSystems."/".autoFormat = true;`.
-
-- The `qemu-vm.nix` module now supports disabling overriding `fileSystems` with
-  `virtualisation.fileSystems`. This enables the user to boot VMs from
-  "external" disk images not created by the qemu-vm module. You can stop the
-  qemu-vm module from overriding `fileSystems` by setting
-  `virtualisation.fileSystems = lib.mkForce { };`.
-
-- The `electron` packages places its application files in
-  `$out/libexec/electron` instead of `$out/lib/electron` now. Packages using
-  electron-builder will fail to build and need to be adjusted by changing `lib`
-  to `libexec`.
-
-- The Linux kernel module `msr` (refer to
-  [`msr(4)`](https://man7.org/linux/man-pages/man4/msr.4.html)), which provides
-  an interface to read and write the model-specific registers (MSRs) of an x86
-  CPU, can now be configured via `hardware.cpu.x86.msr`.
-
-
-- There is a new NixOS option when writing NixOS tests
-  `testing.initrdBackdoor`, that enables `backdoor.service` in initrd. Requires
-  `boot.initrd.systemd.enable` to be enabled. Boot will pause in Stage 1 at
-  `initrd.target`, and will listen for commands from the `Machine` python
-  interface, just like Stage 2 normally does. This enables commands to be sent
-  to test and debug Stage 1. Use `machine.switch_root()` to leave Stage 1 and
-  proceed to Stage 2.
-
