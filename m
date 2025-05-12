From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xarchiver: build with strictDeps=true
Date: Mon, 12 May 2025 22:19:25 +0000
Message-ID: <406599.patch.586abb0c0703@nixpkgs.nixlore.dev>
In-Reply-To: <406599@nixpkgs.nixlore.dev>
References: <406599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406599/commits/586abb0c0703820bf711ac3993662e0e7ff8a331
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xarchiver/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xarchiver/package.nix b/pkgs/by-name/xa/xarchiver/package.nix
index a2cf7b39fa38..33d725d5a8d4 100644
--- a/pkgs/by-name/xa/xarchiver/package.nix
+++ b/pkgs/by-name/xa/xarchiver/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bash,
   fetchFromGitHub,
   gtk3,
   pkg-config,
@@ -32,13 +33,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     intltool
-    pkg-config
+    libxslt
     makeWrapper
+    pkg-config
     wrapGAppsHook3
   ];
   buildInputs = [
     gtk3
-    libxslt
+    bash # so patchShebangs can patch #!/bin/sh in xarchiver.tap
   ];
 
   postFixup = ''
@@ -58,6 +60,8 @@ stdenv.mkDerivation rec {
     }
   '';
 
+  strictDeps = true;
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "GTK frontend to 7z,zip,rar,tar,bzip2, gzip,arj, lha, rpm and deb (open and extract only)";
