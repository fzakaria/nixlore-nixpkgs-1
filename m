From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] frozen-bubble: fix build
Date: Sun, 03 Nov 2024 07:53:35 +0000
Message-ID: <353296.patch.a3f2813995db@nixpkgs.nixlore.dev>
In-Reply-To: <353296@nixpkgs.nixlore.dev>
References: <353296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353296/commits/a3f2813995db8bd418fc7c81cb8785dbbd7c6724
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frozen-bubble/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frozen-bubble/package.nix b/pkgs/by-name/fr/frozen-bubble/package.nix
index d08b5c1ae1ba..40610b9c1ddb 100644
--- a/pkgs/by-name/fr/frozen-bubble/package.nix
+++ b/pkgs/by-name/fr/frozen-bubble/package.nix
@@ -9,7 +9,9 @@
   glib,
   copyDesktopItems,
   makeDesktopItem,
+  fetchpatch,
 }:
+
 perlPackages.buildPerlModule {
   pname = "frozen-bubble";
   version = "2.212";
@@ -19,7 +21,14 @@ perlPackages.buildPerlModule {
     hash = "sha256-ch4E/2nFIzBgZWv79AAqoa6t2WyVNR8MV7uFtto1owU=";
   };
 
-  patches = [ ./fix-compilation.patch ];
+  patches = [
+    ./fix-compilation.patch
+    (fetchpatch {
+      # https://github.com/kthakore/frozen-bubble/pull/82
+      url = "https://github.com/kthakore/frozen-bubble/commit/1aacc67254a0aafd856086cc306e9f7b389c6bf4.patch?full_index=1";
+      hash = "sha256-RqJ+/UFv4esKWZBk0fttsEXhPMislEBTAl2oj4pLAZY=";
+    })
+  ];
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -34,6 +43,7 @@ perlPackages.buildPerlModule {
     perlPackages.SDL
     perlPackages.FileSlurp
   ];
+
   propagatedBuildInputs = with perlPackages; [
     AlienSDL
     CompressBzip2
