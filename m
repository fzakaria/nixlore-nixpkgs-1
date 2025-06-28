From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socklog: 2.1.0 -> 2.1.1
Date: Sat, 28 Jun 2025 04:29:14 +0000
Message-ID: <420688.patch.ead6211ee66d@nixpkgs.nixlore.dev>
In-Reply-To: <420688@nixpkgs.nixlore.dev>
References: <420688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420688/commits/ead6211ee66d85a8e35053ba6a7abfc3a3d5c493
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30a989774a67f59381dbb4077619a796017f73dd)
---
 pkgs/by-name/so/socklog/package.nix | 25 ++++++++++---------------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/so/socklog/package.nix b/pkgs/by-name/so/socklog/package.nix
index 1a50a47c4012..868bbca5aa5c 100644
--- a/pkgs/by-name/so/socklog/package.nix
+++ b/pkgs/by-name/so/socklog/package.nix
@@ -4,16 +4,16 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "socklog";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchurl {
-    url = "https://smarden.org/socklog/socklog-${version}.tar.gz";
-    sha256 = "0mdlmhiq2j2fip7c4l669ams85yc3c1s1d89am7dl170grw9m1ma";
+    url = "https://smarden.org/socklog/socklog-${finalAttrs.version}.tar.gz";
+    hash = "sha256-6xk3JB1seyoEArSf/evwIrsvzaPgDBsaF66Lzx5KObo=";
   };
 
-  sourceRoot = "admin/socklog-${version}";
+  sourceRoot = "admin/socklog-${finalAttrs.version}";
 
   outputs = [
     "out"
@@ -24,11 +24,6 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # Fails to run as user without supplementary groups
     echo "int main() { return 0; }" >src/chkshsgr.c
-
-    # Fixup implicit function declarations
-    sed -i src/pathexec_run.c -e '1i#include <unistd.h>'
-    sed -i src/prot.c -e '1i#include <unistd.h>' -e '2i#include <grp.h>'
-    sed -i src/seek_set.c -e '1i#include <unistd.h>'
   '';
 
   configurePhase = ''
@@ -55,11 +50,11 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "System and kernel logging services";
     homepage = "https://smarden.org/socklog/";
-    license = licenses.publicDomain;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.joachifm ];
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ joachifm ];
   };
-}
+})
