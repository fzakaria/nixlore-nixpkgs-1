From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] desktopToDarwinBundle: use magick instead of magick convert
Date: Fri, 11 Dec 2026 15:53:07 +0000
Message-ID: <600860.patch.bb2b940ba136@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/bb2b940ba136a5cbf4527f3949b79444cc4434c7
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
index 6790754f740a..87b89c4294b9 100644
--- a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
+++ b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
@@ -91,7 +91,7 @@ convertIconTheme() {
         local dim=$((iconSize * scale))
 
         echo "desktopToDarwinBundle: resizing icon $in to $out, size $dim" >&2
-        magick convert -scale "${dim}x${dim}" -density "$density" -units PixelsPerInch "$in" "$out"
+        magick "$in" -scale "${dim}x${dim}" -units PixelsPerInch -density "$density" "$out"
         convertIfUnsupportedIcon "$out" "$iconSize" "$scale"
     }
 
@@ -107,7 +107,7 @@ convertIconTheme() {
 
             echo "desktopToDarwinBundle: rasterizing svg $in to $out, size $dim" >&2
             rsvg-convert --keep-aspect-ratio --width "$dim" --height "$dim" "$in" --output "$out"
-            magick convert -density "$density" -units PixelsPerInch "$out" "$out"
+            magick "$out" -units PixelsPerInch -density "$density" "$out"
             convertIfUnsupportedIcon "$out" "$iconSize" "$scale"
         else
             return 1
@@ -167,7 +167,7 @@ convertIconTheme() {
                 case $type in
                     fixed)
                         local density=$((72 * scale))x$((72 * scale))
-                        magick convert -density "$density" -units PixelsPerInch "$icon" "$result"
+                        magick "$icon" -units PixelsPerInch -density "$density" "$result"
                         convertIfUnsupportedIcon "$result" "$iconSize" "$scale"
                         foundIcon=OTHER
                         ;;
