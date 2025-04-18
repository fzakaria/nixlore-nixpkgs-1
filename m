From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charliecloud: 0.24 -> 0.38
Date: Fri, 18 Apr 2025 02:12:41 +0000
Message-ID: <399633.patch.ef0f60d4b915@nixpkgs.nixlore.dev>
In-Reply-To: <399633@nixpkgs.nixlore.dev>
References: <399633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399633/commits/ef0f60d4b915645860d98704cf6f5465bd60405d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hpc/charliecloud/compare/v0.24...v0.38
---
 pkgs/by-name/ch/charliecloud/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ch/charliecloud/package.nix b/pkgs/by-name/ch/charliecloud/package.nix
index dd831bd34ebd..f14227833d94 100644
--- a/pkgs/by-name/ch/charliecloud/package.nix
+++ b/pkgs/by-name/ch/charliecloud/package.nix
@@ -13,26 +13,30 @@
   findutils,
   sudo,
   nixosTests,
+  pkg-config,
+  fuse3,
 }:
 
-stdenv.mkDerivation rec {
-
-  version = "0.24";
+stdenv.mkDerivation (finalAttrs: {
   pname = "charliecloud";
+  version = "0.38";
 
   src = fetchFromGitHub {
     owner = "hpc";
     repo = "charliecloud";
-    rev = "v${version}";
-    sha256 = "sha256-kdaVlwE3vdCxsmJTOUwx8J+9UcBuXbKDwS2MHX2ZPPM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Mr2Qa1PRTarJ0I8nkH/Xsq8QN3OxOfL8tpl1lL1WV0c=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     makeWrapper
+    pkg-config
   ];
+
   buildInputs = [
     docker
+    fuse3
     (python3.withPackages (ps: [
       ps.lark
       ps.requests
@@ -48,11 +52,12 @@ stdenv.mkDerivation rec {
     in
     [
       "--with-python=${pythonEnv}/bin/python3"
+      "-disable-bundled-lark"
     ];
 
   preConfigure = ''
     patchShebangs test/
-    substituteInPlace configure.ac --replace "/usr/bin/env" "${coreutils}/bin/env"
+    substituteInPlace configure.ac --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
   '';
 
   makeFlags = [
@@ -94,5 +99,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.bzizou ];
     platforms = lib.platforms.linux;
   };
-
-}
+})
