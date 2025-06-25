From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libcap_ng: modernize
Date: Wed, 25 Jun 2025 18:46:59 +0000
Message-ID: <420001.patch.1eb140ab221d@nixpkgs.nixlore.dev>
In-Reply-To: <420001@nixpkgs.nixlore.dev>
References: <420001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420001/commits/1eb140ab221dd9780166ebd168fc1c3c730bb871
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcap_ng: modernize
---
 pkgs/by-name/li/libcap_ng/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index 6435e5b676bf..1e6d2f83ff70 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -4,15 +4,18 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libcap-ng";
   version = "0.8.5";
 
   src = fetchurl {
-    url = "https://people.redhat.com/sgrubb/libcap-ng/libcap-ng-${version}.tar.gz";
+    url = "https://people.redhat.com/sgrubb/libcap-ng/libcap-ng-${finalAttrs.version}.tar.gz";
     hash = "sha256-O6UpTRy9+pivqs+8ALavntK4PoohgXGF39hEzIx6xv8=";
   };
 
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   outputs = [
     "out"
     "dev"
@@ -23,10 +26,11 @@ stdenv.mkDerivation rec {
     "--without-python"
   ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://people.redhat.com/sgrubb/libcap-ng/ChangeLog";
     description = "Library for working with POSIX capabilities";
     homepage = "https://people.redhat.com/sgrubb/libcap-ng/";
-    platforms = platforms.linux;
-    license = licenses.lgpl21;
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl21;
   };
-}
+})
