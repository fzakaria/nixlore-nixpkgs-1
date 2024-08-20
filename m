From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] pixelflasher: dynamically resolve android-tools path
Date: Tue, 20 Aug 2024 23:06:34 +0000
Message-ID: <336191.patch.bf7aa7212020@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/bf7aa72120201d7b1ac8aff39354b32b9c8115bd
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default android-tools path was set statically,
which would cause the path to not be resolved
if the android-tools were updated. This commit
fixes the path to be resolved dynamically.
---
 pkgs/by-name/pi/pixelflasher/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index e3d305a6cc2b..35d69688bb14 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -10,7 +10,6 @@
   substituteAll,
   wrapGAppsHook3,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixelflasher";
   version = "7.9.2.4";
@@ -52,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   patchPhase = ''
     # we set the default android-tools path for convenience
     substituteInPlace config.py --replace-fail \
-      "platform_tools_path = None" "platform_tools_path = '${lib.getBin android-tools}/bin'"
+      "platform_tools_path = None" "platform_tools_path = '/run/current-system/sw/bin/'"
   '';
 
   buildPhase = ''
