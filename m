From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] libideviceactivation: 1.1.1 -> 1.1.1-unstable-2024-05-29
Date: Thu, 19 Sep 2024 00:18:02 +0000
Message-ID: <342912.patch.c16cbfd96716@nixpkgs.nixlore.dev>
In-Reply-To: <342912@nixpkgs.nixlore.dev>
References: <342912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342912/commits/c16cbfd967164650218e4bacb74c5bee8763ba1c
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/libideviceactivation/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libideviceactivation/package.nix b/pkgs/by-name/li/libideviceactivation/package.nix
index dffe780d28a8..012c84680c34 100644
--- a/pkgs/by-name/li/libideviceactivation/package.nix
+++ b/pkgs/by-name/li/libideviceactivation/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libideviceactivation";
-  version = "1.1.1";
+  version = "1.1.1-unstable-2024-05-29";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libideviceactivation";
-    rev = "refs/tags/${finalAttrs.version}";
+    rev = "ecc10ef8048c6591b936c5ca1b0971157087e6b2";
     hash = "sha256-owcQpCN4+A785oy9pCboJIyfpgZ6X+8PRzqGtWpYl2w=";
   };
 
@@ -41,15 +41,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  meta = {
-    description = "Library to manage the activation process of Apple iOS devices";
+  meta = with lib; {
     homepage = "https://libimobiledevice.org";
-    license = with lib.licenses; [
+    description = "Library to manage the activation process of Apple iOS devices";
+    license = with licenses; [
       lgpl21
       gpl3
     ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      clebs
+      frontear
+    ];
     mainProgram = "ideviceactivation";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ clebs ];
   };
 })
