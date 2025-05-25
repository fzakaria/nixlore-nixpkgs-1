From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtracefs: remove unused valgrind
Date: Sun, 25 May 2025 11:43:37 +0000
Message-ID: <410769.patch.88ef07a44eb3@nixpkgs.nixlore.dev>
In-Reply-To: <410769@nixpkgs.nixlore.dev>
References: <410769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410769/commits/88ef07a44eb3e7189d9470b5b834e0fae0e0a550
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtracefs/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libtracefs/package.nix b/pkgs/by-name/li/libtracefs/package.nix
index d60221e81afd..5e4189e138c1 100644
--- a/pkgs/by-name/li/libtracefs/package.nix
+++ b/pkgs/by-name/li/libtracefs/package.nix
@@ -8,13 +8,11 @@
   xmlto,
   docbook_xml_dtd_45,
   docbook_xsl,
-  valgrind,
   sourceHighlight,
   meson,
   flex,
   bison,
   ninja,
-  cunit,
   gitUpdater,
   fetchpatch,
 }:
@@ -55,7 +53,6 @@ stdenv.mkDerivation rec {
     xmlto
     docbook_xml_dtd_45
     docbook_xsl
-    valgrind
     sourceHighlight
     flex
     bison
@@ -67,8 +64,7 @@ stdenv.mkDerivation rec {
     "docs"
   ];
 
-  doCheck = true;
-  checkInputs = [ cunit ];
+  doCheck = false; # needs root
 
   passthru.updateScript = gitUpdater {
     # No nicer place to find latest release.
