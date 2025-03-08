From: "aspauldingcode" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplify installPhase
Date: Sat, 08 Mar 2025 22:43:38 +0000
Message-ID: <388312.patch.52254eaef329@nixpkgs.nixlore.dev>
In-Reply-To: <388312@nixpkgs.nixlore.dev>
References: <388312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388312/commits/52254eaef3295f00421086aab46f2c151ed6a842
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macos-instantview/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/macos-instantview/package.nix b/pkgs/by-name/ma/macos-instantview/package.nix
index 48eac7dee71a..5ec97b40e381 100644
--- a/pkgs/by-name/ma/macos-instantview/package.nix
+++ b/pkgs/by-name/ma/macos-instantview/package.nix
@@ -27,15 +27,8 @@ stdenvNoCC.mkDerivation (self: {
     # Extract the DMG using 7zip
     7zz x "$src" -oextracted -y
 
-    # Find the extracted app bundle
-    appPath=$(find extracted -name 'macOS InstantView.app' -type d | head -n 1)
-
-    if [ -z "$appPath" ]; then
-      echo "Error: macOS InstantView.app not found in extracted DMG"
-      exit 1
-    fi
-
-    mv "$appPath" "$out/Applications/"
+    # Move the extracted contents to $out
+    cp -r extracted/* "$out/Applications/"
 
     runHook postInstall
   '';
