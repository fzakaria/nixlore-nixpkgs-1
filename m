From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] u-config: manually invoke cc instead of using Makefile
Date: Wed, 20 Nov 2024 20:12:03 +0000
Message-ID: <357648.patch.c90afaaa3b54@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/c90afaaa3b54721f270bc2dbc855751c6c1fb22b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile in the repo is not intended for packagers and recommends
manual compilation. This also lets us drop the `pkg-config` dependency.
---
 .../by-name/u-/u-config-unwrapped/package.nix | 38 +++++++++++++------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
index 578c2990cda2..bc35a80319f4 100644
--- a/pkgs/by-name/u-/u-config-unwrapped/package.nix
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pkg-config,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,28 +16,44 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-r1zcXKLqw/gK+9k3SX7OCBaZhvV2ya5VC9O3h+WdkyY=";
   };
 
-  makeFlags = [
-    "CROSS=${stdenv.cc.targetPrefix}"
-    "CC=${lib.getExe stdenv.cc}"
+  nativeBuildInputs = [
+    installShellFiles
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  dontConfigure = true;
 
-  buildFlags = [ "pkg-config" ];
+  buildPhase = ''
+    runHook preBuild
 
-  installPhase = ''
-    runHook preInstall
+    # Every pkg-config implementation needs distro-specific configuration for where the .pc
+    # files are installed, hence the default Makefile does not contain target for building
+    # and installation, only for development. Instead of using it, we build the u-config via
+    # manual CC invocation. Since on NixOS there is no global pc-path we set it to /var/empty
+    # and rely on pkg-config-wrapper to provide the correct search path at runtime.
+    $CC -DPKG_CONFIG_LIBDIR=\"/var/empty\" -Os \
+      -o ${finalAttrs.meta.mainProgram} generic_main.c
 
-    install -Dm755 pkg-config -t $out/bin
-
-    runHook postInstall
+    runHook postBuild
   '';
 
+  installPhase =
+    let
+      binName = "${finalAttrs.meta.mainProgram}${stdenv.hostPlatform.extensions.executable}";
+    in
+    ''
+      runHook preInstall
+
+      installBin ${binName}
+
+      runHook postInstall
+    '';
+
   meta = {
     description = "Smaller, simpler, portable pkg-config clone";
     homepage = "https://github.com/skeeto/u-config";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.all;
+    mainProgram = "pkg-config";
   };
 })
