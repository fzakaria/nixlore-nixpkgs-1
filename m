From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libtool: improve cross-compilation support
Date: Sat, 14 Sep 2024 17:09:04 +0000
Message-ID: <341882.patch.719dd870bc5c@nixpkgs.nixlore.dev>
In-Reply-To: <341882@nixpkgs.nixlore.dev>
References: <341882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341882/commits/719dd870bc5cf82cb90a3b7ef381bf8e120c5749
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/libtool/libtool2.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index df07a2f6a5bf..e79cd06a9d74 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -2,6 +2,7 @@
 , runtimeShell
 , updateAutotoolsGnuConfigScriptsHook
 , file
+, pkgsHostTarget
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -9,7 +10,13 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
-stdenv.mkDerivation rec {
+# Using pkgsHostTarget.targetPackages.stdenv.mkDerivation here, because
+# libtool does not support build/host/target as we know it. We have to
+# configure libtool with --host=$target and make sure only the target C
+# compiler is available during the configure, because otherwise libtool will
+# attempt to call the x86 compiler when it is used to cross-compile something.
+
+pkgsHostTarget.targetPackages.stdenv.mkDerivation rec {
   pname = "libtool";
   version = "2.4.7";
 
@@ -70,5 +77,7 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = platforms.unix;
     mainProgram = "libtool";
+    # Actually cross-compiling libtool is broken
+    broken = stdenv.buildPlatform != stdenv.hostPlatform;
   };
 }
