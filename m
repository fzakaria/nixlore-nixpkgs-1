From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bicon: modernize
Date: Wed, 08 Jan 2025 12:02:03 +0000
Message-ID: <372110.patch.a09f632722c6@nixpkgs.nixlore.dev>
In-Reply-To: <372110@nixpkgs.nixlore.dev>
References: <372110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372110/commits/a09f632722c6f6f5f80366b69a710c55a680771b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicon/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bi/bicon/package.nix b/pkgs/by-name/bi/bicon/package.nix
index 06e00f358f46..62a0a8db3b6e 100644
--- a/pkgs/by-name/bi/bicon/package.nix
+++ b/pkgs/by-name/bi/bicon/package.nix
@@ -10,13 +10,13 @@
   xkbutils,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bicon";
-  version = "unstable-2024-01-31";
+  version = "0.5-unstable-2024-01-31";
 
   src = fetchFromGitHub {
     owner = "behdad";
-    repo = pname;
+    repo = "bicon";
     rev = "48720c0f22197d4d5f7b0f5162a3d8f071e6e8a8";
     hash = "sha256-4pvI4T+fdgCirHDc0h3vP5AZyqfnBKv5R3fJICnpmF4=";
   };
@@ -36,15 +36,15 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Bidirectional console";
     homepage = "https://github.com/behdad/bicon";
-    license = [
-      licenses.lgpl21
-      licenses.psfl
-      licenses.bsd0
+    license = with lib.licenses; [
+      lgpl21
+      psfl
+      bsd0
     ];
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
