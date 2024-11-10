From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bluez.updateScript: init
Date: Sun, 10 Nov 2024 10:37:55 +0000
Message-ID: <354965.patch.c100b5419d10@nixpkgs.nixlore.dev>
In-Reply-To: <354965@nixpkgs.nixlore.dev>
References: <354965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354965/commits/c100b5419d10235d46b3176e7d1b6503eba887cc
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index bd9a612416da..8e0bd148de08 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -20,6 +20,7 @@
 , gobject-introspection
 , buildPackages
 , installTests ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
+, gitUpdater
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -168,6 +169,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = gitUpdater {
+    url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git";
+  };
+
   meta = {
     homepage = "https://www.bluez.org/";
     description = "Official Linux Bluetooth protocol stack";
