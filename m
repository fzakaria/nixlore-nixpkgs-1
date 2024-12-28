From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnav: fix cross compilation
Date: Sat, 28 Dec 2024 14:20:31 +0000
Message-ID: <368825.patch.2c7e463eb635@nixpkgs.nixlore.dev>
In-Reply-To: <368825@nixpkgs.nixlore.dev>
References: <368825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368825/commits/2c7e463eb635fdd18bbbd7d811853712c26e56ba
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnav/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 1cbe887b1f07..ba77a3dce29a 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pcre2,
   sqlite,
   ncurses,
@@ -36,13 +37,21 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   separateDebugInfo = true;
 
+  patches = [
+    # fix cross-build of rust dependencies
+    # https://github.com/tstack/lnav/pull/1360
+    (fetchpatch {
+      url = "https://github.com/tstack/lnav/pull/1360/commits/2b0d2c402f4c11b31bd3dc804344f121dff4c08e.patch";
+      hash = "sha256-dDDc3ijEn/TbmAPxFn4bi6800cTEPoOqoXtqXq53xzo=";
+    })
+  ];
+
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     autoconf
     automake
     zlib
-    curl.dev
     re2c
     cargo
     rustPlatform.cargoSetupHook
@@ -76,6 +85,10 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
+  # in cross, curl-config does not work, and ./configure does not determine
+  # that it needs -lcurl
+  configureFlags = [ "LDFLAGS=-lcurl" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
