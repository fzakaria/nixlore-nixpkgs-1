From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munge: Fix installation paths
Date: Thu, 20 Jun 2024 07:21:18 +0000
Message-ID: <319401.rc1647083867@nixpkgs.nixlore.dev>
In-Reply-To: <319401.rc1638047637@nixpkgs.nixlore.dev>
References: <319401@nixpkgs.nixlore.dev> <319401.rc1638047637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319401#discussion_r1647083867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/munge/default.nix b/pkgs/tools/security/munge/default.nix
> @@ -1,42 +1,73 @@
> [...]
> +    "--with-sysconfigdir=/etc/default"
> +
> +    # Install data to proper directories
> +    "--with-pkgconfigdir=${placeholder "out"}/lib/pkgconfig"
> +    "--with-systemdunitdir=${placeholder "out"}/lib/systemd/system"
> +
> +    # Cross-compilation fixes
>      "--with-libgcrypt-prefix=${libgcrypt.dev}"

Okay, done.

By the way, I managed to reproduce a cross failure with `pkgsCross.aarch64-multiplatform.munge` when I revert https://github.com/NixOS/nixpkgs/commit/faacc88c93086982e2c95708176863f415e03810.

The `libgcrypt.dev` in `nativeBuildInputs` is needed for `libgcrypt.m4` to be picked up for `ACLOCAL_PATH` (see also https://github.com/NixOS/nixpkgs/pull/311773#discussion_r1612536323). And `--with-libgcrypt-prefix` is probably needed because the m4 file/`libgcrypt-config` cannot handle multiple outputs.

It appears possible to force it to use `pkg-config` but that is no less hacky:

Patch
```patch
diff --git a/pkgs/tools/security/munge/default.nix b/pkgs/tools/security/munge/default.nix
index f21a9e17add3..1a7ada38fa95 100644
--- a/pkgs/tools/security/munge/default.nix
+++ b/pkgs/tools/security/munge/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkg-config,
   fetchFromGitHub,
   autoreconfHook,
   libgcrypt,
@@ -21,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
-    libgcrypt # provides libgcrypt.m4
+    pkg-config
   ];
 
   buildInputs = [
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdunitdir=${placeholder "out"}/lib/systemd/system"
 
     # Cross-compilation hacks
-    "--with-libgcrypt-prefix=${lib.getDev libgcrypt}"
+    "GPGRT_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
     # workaround for cross compilation: https://github.com/dun/munge/issues/103
     "ac_cv_file__dev_spx=no"
     "x_ac_cv_check_fifo_recvfd=no"
@@ -57,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     "sysconfigdir=${placeholder "out"}/etc/default"
   ];
 
+  preAutoreconf = ''
+    # For some reason, automake setup hook does not pick it up from buildInputs.
+    addAclocals "${lib.getDev libgcrypt}"
+  '';
+
   postInstall = ''
     # rmdir will notify us if anything new is installed to the directories.
     rmdir "$out"/{var{/{lib,log}{/munge,},},etc/munge}
```
Ideally, all of this would be resolved upstream but `m4` is the opposite of exciting to work with.
