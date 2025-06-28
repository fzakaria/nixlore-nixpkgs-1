From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ace: 7.0.11 -> 8.0.4
Date: Sat, 28 Jun 2025 18:55:02 +0000
Message-ID: <420816.patch.a98bd4f17694@nixpkgs.nixlore.dev>
In-Reply-To: <420816@nixpkgs.nixlore.dev>
References: <420816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420816/commits/a98bd4f176949545057c775244c4f00aaf90cbc6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/ace/package.nix | 38 ++++++++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ac/ace/package.nix b/pkgs/by-name/ac/ace/package.nix
index 6b927e741c95..95701e97198b 100644
--- a/pkgs/by-name/ac/ace/package.nix
+++ b/pkgs/by-name/ac/ace/package.nix
@@ -7,13 +7,13 @@
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ace";
-  version = "7.0.11";
+  version = "8.0.4";
 
   src = fetchurl {
-    url = "https://download.dre.vanderbilt.edu/previous_versions/ACE-${version}.tar.bz2";
-    sha256 = "sha256-r+LRiu/u1qMcbrjkSr8ErnemX6zvhgvc5cLWu8AQhww=";
+    url = "https://download.dre.vanderbilt.edu/previous_versions/ACE-src-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-OkNYxVuZCA8Nxpjv+Nsz/0r/JalhrycTXqxSlIr7dZU=";
   };
 
   enableParallelBuilding = true;
@@ -30,8 +30,10 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs ./MPC/prj_install.pl
+    patchShebangs ./bin/mwc.pl
   '';
 
+  # ACE.mwc: Built a select subset of components in the ACE release
   preConfigure = ''
     export INSTALL_PREFIX=$out
     export ACE_ROOT=$(pwd)
@@ -39,6 +41,32 @@ stdenv.mkDerivation rec {
     echo '#include "ace/config-linux.h"' > ace/config.h
     echo 'include $(ACE_ROOT)/include/makeinclude/platform_linux.GNU'\
     > include/makeinclude/platform_macros.GNU
+    cat <<EOF > "$ACE_ROOT/ACE.mwc"
+    workspace {
+        exclude {
+            apps/gperf/tests
+            apps/Gateway
+            apps/JAWS
+            apps/JAWS2
+            apps/JAWS3
+            apps/drwho
+            apps/mkcsregdb
+            apps/soreduce
+
+            ACEXML/tests
+            Kokyu/tests
+            ACEXML/examples
+            netsvcs/clients
+            protocols/examples
+
+            ASNMP
+            examples
+            performance-tests
+            websvcs
+        }
+    }
+    EOF
+    ./bin/mwc.pl -type gnuace ACE.mwc
   '';
 
   meta = {
@@ -49,4 +77,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ nico202 ];
     platforms = lib.platforms.linux;
   };
-}
+})
