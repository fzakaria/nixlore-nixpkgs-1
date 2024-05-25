From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernels - zen, lqx, xanmod and libre - ignore argsOverride
Date: Sat, 25 May 2024 13:41:56 +0000
Message-ID: <314591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314591
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mainline / hardened / testing / ... kernels can be painlessly modified via `argsOverride`:
```
nix-repl> (pkgs.linux.override { argsOverride = { version = "123"; }; }).version       
"123"
```
Sadly, this does not work with a bunch of other kernel variants:
```
nix-repl> (pkgs.linux_zen.override { argsOverride = { version = "123"; }; }).version
"6.9.1"

nix-repl> (pkgs.linux_lqx.override { argsOverride = { version = "123"; }; }).version           
"6.8.10"

nix-repl> (pkgs.linux_xanmod.override { argsOverride = { version = "123"; }; }).version
"6.6.31"

nix-repl> (pkgs.linux_latest-libre.override { argsOverride = { version = "123"; }; }).version
"6.9.1"
```

### Expected behavior
All kernels should honor `argsOverride`

### Additional context
I am not entirely sure how dynamic binding is implemented in kernel stuff, however slightly changing xanmod parts this way 
```diff
diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 3135eefab984..db8defc1a29e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -1,23 +1,22 @@
-{ lib, stdenv, fetchFromGitHub, buildLinux, ... } @ args:
+{ lib, stdenv, fetchFromGitHub, buildLinux, variant, ... } @ args:
 
 let
   # These names are how they are designated in https://xanmod.org.
 
   # NOTE: When updating these, please also take a look at the changes done to
   # kernel config in the xanmod version commit
-  ltsVariant = {
-    version = "6.6.31";
-    hash = "sha256-Hs2DjNG7mj4qb1P0u7XAgrNizx8oqs1ot563IvRKnhU=";
-    variant = "lts";
-  };
-
-  mainVariant = {
-    version = "6.8.10";
-    hash = "sha256-lGzZThINyeZrMBDaGVujXB+DzIdfFBo7Z/Bhyj21I2g=";
-    variant = "main";
+  variants = {
+    lts = {
+      version = "6.6.31";
+      hash = "sha256-Hs2DjNG7mj4qb1P0u7XAgrNizx8oqs1ot563IvRKnhU=";
+    };
+    main = {
+      version = "6.8.10";
+      hash = "sha256-lGzZThINyeZrMBDaGVujXB+DzIdfFBo7Z/Bhyj21I2g=";
+    };
   };
 
-  xanmodKernelFor = { version, suffix ? "xanmod1", hash, variant }: buildLinux (args // rec {
+  xanmodKernelFor = { version, suffix ? "xanmod1", hash }: buildLinux (args // rec {
     inherit version;
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
 
@@ -55,7 +54,4 @@ let
     };
   } // (args.argsOverride or { }));
 in
-{
-  lts = xanmodKernelFor ltsVariant;
-  main = xanmodKernelFor mainVariant;
-}
+  xanmodKernelFor variants.${variant}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 24eadff372f1..27ab4e02b362 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -241,15 +241,15 @@ in {
 
     # This contains the variants of the XanMod kernel
     xanmodKernels = callPackage ../os-specific/linux/kernel/xanmod-kernels.nix {
+      variant = "lts";
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
       ];
     };
-
-    linux_xanmod = xanmodKernels.lts;
-    linux_xanmod_stable = xanmodKernels.main;
-    linux_xanmod_latest = xanmodKernels.main;
+    linux_xanmod = xanmodKernels;
+    linux_xanmod_stable = xanmodKernels.override {variant = "main";};
+    linux_xanmod_latest = xanmodKernels.override {variant = "main";};
 
     linux_libre = deblobKernel packageAliases.linux_default.kernel;
 
```
seems to fix  `argsOverride`:
```
nix-repl> (pkgs.linux_xanmod.override { argsOverride = { version = "123"; }; }).version
"123"
```
zen and lqx look similar to xanmod, no idea about libre

### Notify maintainers
Pinging people who seem to update affected packages often
@zzzsyyy @JerrySM64 @K900 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31-xanmod1, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qjn46ly46g7vyrg46k3n7j1f23jfjby0-source/files/nixos-unstable`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314591
