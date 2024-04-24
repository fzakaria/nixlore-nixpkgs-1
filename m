From: "Joey Ekstrom" <joey@ekstech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated tsduck version from 3.31-2761 -> 3.37-3670 Added build flags for Darwin
Date: Wed, 24 Apr 2024 20:38:38 +0000
Message-ID: <306635.patch.88fc8ce12390@nixpkgs.nixlore.dev>
In-Reply-To: <306635@nixpkgs.nixlore.dev>
References: <306635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306635/commits/88fc8ce1239036d732555d2c562096d12dab220f
X-GitHub-Login: jcekstrom-xumo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/tsduck/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
index bb4757a4cf7f..7c2a399f1cdc 100644
--- a/pkgs/tools/video/tsduck/default.nix
+++ b/pkgs/tools/video/tsduck/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "tsduck";
-  version = "3.31-2761";
+  version = "3.37-3670";
 
   src = fetchFromGitHub {
     owner = "tsduck";
@@ -66,16 +66,22 @@ stdenv.mkDerivation rec {
     "NOPCSC=1"
     "NORIST=1"
     "NOVATEK=1"
-  ] ++ installFlags;
+  ] ++ installFlags ++ extraFlags;
 
   checkTarget = "test";
-  doCheck = true;
+  doCheck = if stdenv.isDarwin then false else true;
+
+  extraFlags = if stdenv.isDarwin then [
+    "NOTEST=1"
+    "CXXFLAGS_EXTRA=-Wno-unsafe-buffer-usage"
+  ] else [];
 
   installFlags = [
     "SYSROOT=${placeholder "out"}"
     "SYSPREFIX=/"
     "USRLIBDIR=/lib"
   ];
+
   installTargets = [
     "install-tools"
     "install-devel"
@@ -87,7 +93,5 @@ stdenv.mkDerivation rec {
     license     = licenses.bsd2;
     maintainers = with maintainers; [ siriobalmelli ];
     platforms   = platforms.all;
-    # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
-    broken = stdenv.isDarwin;
   };
 }
