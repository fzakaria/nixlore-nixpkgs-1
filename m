From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] u-config: build without using Makefile
Date: Sun, 06 Apr 2025 18:23:07 +0000
Message-ID: <396618.patch.2c643e7f718d@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/2c643e7f718d34919cbc41ce79c547f8c838da98
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recommends to build binaries directly without using the
makefile.
---
 pkgs/by-name/u-/u-config/package.nix | 33 ++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 1865cba8464f..999b9fb9885e 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -2,11 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pkg-config,
+  installShellFiles,
   nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs:
+let
+  binary = finalAttrs.meta.mainProgram + stdenv.hostPlatform.extensions.executable;
+  cppflags = lib.mapAttrsToList (name: value: "-D${name}=\"${value}\"") {
+    # set these to empty strings as there are no central directories for
+    # pkg-config modules, header files or libraries
+    PKG_CONFIG_PREFIX = "";
+    PKG_CONFIG_LIBDIR = "";
+    PKG_CONFIG_SYSTEM_INCLUDE_PATH = "";
+    PKG_CONFIG_SYSTEM_LIBRARY_PATH = "";
+  };
+in {
   pname = "u-config";
   version = "0.33.3";
 
@@ -17,19 +28,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2chZwS8aC7mbPJwsf5tju2ZNZNda650qT+ARjNJ2k2g=";
   };
 
-  makeFlags = [
-    "CROSS=${stdenv.cc.targetPrefix}"
-    "CC=${lib.getExe stdenv.cc}"
-  ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  dontConfigure = true;
 
-  nativeBuildInputs = [ pkg-config ];
+  # build without using Makefile as recommended by upstream
+  buildPhase = ''
+    runHook preBuild
 
-  buildFlags = [ "pkg-config" ];
+    $CC -o ${binary} ${lib.escapeShellArgs cppflags} generic_main.c
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 pkg-config -t $out/bin
+    installBin ${binary}
 
     runHook postInstall
   '';
