From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] zoom-us: use relative path in .desktop file
Date: Tue, 08 Apr 2025 08:27:22 +0000
Message-ID: <397036.patch.e46fc400591b@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036/commits/e46fc400591b6e51b06686676e67fa7d28e9fb40
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/308324
https://github.com/NixOS/nixpkgs/pull/348601
---
 pkgs/by-name/zo/zoom-us/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index ba68f895652a..63d685c61714 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -186,7 +186,7 @@ stdenv.mkDerivation {
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       # Desktop File
       substituteInPlace $out/share/applications/Zoom.desktop \
-          --replace-fail "Exec=/usr/bin/zoom" "Exec=$out/bin/zoom"
+          --replace-fail Exec={/usr/bin/,}zoom
 
       for i in aomhost zopen ZoomLauncher ZoomWebviewHost; do
         if [ -f $out/opt/zoom/$i ]; then
