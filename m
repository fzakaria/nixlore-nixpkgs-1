From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktopToDarwinBundle: Avoid relying on PATH
Date: Sun, 29 Dec 2024 12:09:26 +0000
Message-ID: <369095.patch.8889ad012306@nixpkgs.nixlore.dev>
In-Reply-To: <369095@nixpkgs.nixlore.dev>
References: <369095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369095/commits/8889ad0123069cfdde5528058fb2b3cc08adba32
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a substitution to ensure the correct icnsutil is used no matter the
presence of buildInputs like libicns.

Fixes #358719
---
 pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh | 4 ++--
 pkgs/top-level/all-packages.nix                            | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
index 6790754f740a..e75cb2d72bfc 100644
--- a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
+++ b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
@@ -124,7 +124,7 @@ convertIconTheme() {
 
         if [[ ($scale -eq 1) && ($iconSize -eq 32 || $iconSize -eq 16) ]]; then
             echo "desktopToDarwinBundle: converting ${iconSize}x icon to argb" >&2
-            icnsutil convert "$out" "$in"
+            @icnsutil@/bin/icnsutil convert "$out" "$in"
             rm "$in"
         fi
     }
@@ -208,7 +208,7 @@ convertIconTheme() {
 
     iconsdir=$(getIcons "$sharePath" "apps/${iconName}" "$theme")
     if [[ -n "$(ls -A1 "$iconsdir")" ]]; then
-        icnsutil compose --toc "$out/${iconName}.icns" "$iconsdir/"*
+        @icnsutil@/bin/icnsutil compose --toc "$out/${iconName}.icns" "$iconsdir/"*
     else
         echo "Warning: no icons were found. Creating an empty icon for ${iconName}.icns."
         touch "$out/${iconName}.icns"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85278cf90f59..f3ebc05f5c78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -921,8 +921,10 @@ with pkgs;
       writeDarwinBundle
       librsvg
       imagemagick
-      (onlyBin python3Packages.icnsutil)
     ];
+    substitutions = {
+      icnsutil = (onlyBin python3Packages.icnsutil);
+    };
   } ../build-support/setup-hooks/desktop-to-darwin-bundle.sh;
 
   keepBuildTree = makeSetupHook {
