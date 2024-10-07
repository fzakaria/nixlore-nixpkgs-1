From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkuPackages.*: add an 'akku-' prefix to the package names
Date: Mon, 07 Oct 2024 02:03:17 +0000
Message-ID: <346987.patch.a6614061b679@nixpkgs.nixlore.dev>
In-Reply-To: <346987@nixpkgs.nixlore.dev>
References: <346987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346987/commits/a6614061b67983b29a987c3d5908cdbc9b535f23
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
index 78cbcace5d5c..bb1fc6c1e256 100644
--- a/pkgs/tools/package-management/akku/default.nix
+++ b/pkgs/tools/package-management/akku/default.nix
@@ -1,11 +1,5 @@
-{ lib, newScope, stdenv, fetchurl }:
+{ lib, newScope, fetchurl }:
 lib.makeScope newScope (self: rec {
-
-  fetchAkku = { name, url, sha256, ... }:
-    fetchurl {
-      inherit url sha256;
-    };
-
   akkuDerivation = self.callPackage ./akkuDerivation.nix { };
   akku = self.callPackage ./akku.nix { };
 
@@ -14,11 +8,11 @@ lib.makeScope newScope (self: rec {
       overrides = self.callPackage ./overrides.nix { };
       makeAkkuPackage = akkuself: pname:
         { version, dependencies, dev-dependencies, license, url, sha256, source, synopsis ? "", homepage ? "", ... }:
-        (akkuDerivation rec {
-          inherit version pname;
-          src = fetchAkku {
+        (akkuDerivation {
+          pname = "akku-${pname}";
+          inherit version;
+          src = fetchurl {
             inherit url sha256;
-            name = pname;
           };
           buildInputs = builtins.map (x: akkuself.${x}) dependencies;
           r7rs = source == "snow-fort";
