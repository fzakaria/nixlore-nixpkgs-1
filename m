From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ghidra-bin: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:47:02 +0000
Message-ID: <601280.patch.2d69c886e8c5@nixpkgs.nixlore.dev>
In-Reply-To: <601280@nixpkgs.nixlore.dev>
References: <601280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601280/commits/2d69c886e8c5aaa94fc73a17b581ec86ed220e69
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghidra-bin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gh/ghidra-bin/package.nix b/pkgs/by-name/gh/ghidra-bin/package.nix
index a13a494bfd80..ea4410abe587 100644
--- a/pkgs/by-name/gh/ghidra-bin/package.nix
+++ b/pkgs/by-name/gh/ghidra-bin/package.nix
@@ -9,6 +9,7 @@
   makeDesktopItem,
   copyDesktopItems,
   icoutils,
+  bashNonInteractive,
 
   writeShellApplication,
   nix-update,
@@ -30,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ueJ5zUytJsXR6S3o/s/Qgp+MBWKFKsu3jhWQstTpqeI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     icoutils
@@ -40,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     (lib.getLib stdenv.cc.cc)
     pam
+    bashNonInteractive # Shebangs of ghidraRun and the support and debugger launcher scripts
   ];
 
   dontStrip = true;
