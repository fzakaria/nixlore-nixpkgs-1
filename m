From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] pixelflasher: build with python 3.12 and 3.11
Date: Tue, 20 Aug 2024 23:06:30 +0000
Message-ID: <336191.patch.9eea0bb29912@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/9eea0bb29912a31d09dca521ca4b2c3f5e37eaac
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 72db01f1af16..fdb48e04029d 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -5,7 +5,7 @@
   lib,
   makeDesktopItem,
   nix-update-script,
-  python311,
+  python3,
   stdenv,
   substituteAll,
   wrapGAppsHook3,
@@ -22,9 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5LKvLb7QiHZl80+T3+IcuhLyySkVQJl4E6ItJ8Cmdsw=";
   };
 
+  disabled = python3.pythonOlder "3.11";
+
   nativeBuildInputs = [ wrapGAppsHook3 ];
 
-  buildInputs = with python311.pkgs; [
+  buildInputs = with python3.pkgs; [
     android-tools
     attrdict
     beautifulsoup4
