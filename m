From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] pixelflasher: use copyDesktopItems
Date: Tue, 20 Aug 2024 23:06:38 +0000
Message-ID: <336191.patch.f70f067769b8@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/f70f067769b8290cf24bf56339d5328efcaabb93
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index ae74e453f9f2..decd0a0e3340 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -61,9 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
+    runHook preInstall
     install -D dist/PixelFlasher $out/bin/pixelflasher
     install -D images/icon-dark-256.png $out/share/pixmaps/pixelflasher.png
-    ln -s ${finalAttrs.desktopItem}/share/applications $out/share/
+    runHook postInstall
   '';
 
   preFixup = ''
