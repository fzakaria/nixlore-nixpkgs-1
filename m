From: "ioitiki" <andymalkin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix formatting issues
Date: Thu, 27 Mar 2025 04:22:42 +0000
Message-ID: <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
In-Reply-To: <393606@nixpkgs.nixlore.dev>
References: <393606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393606/commits/da0b5ee9a78e1fca3c19e18e32ded75be00f9b7b
X-GitHub-Login: ioitiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 668934db4c3f..7a13a88fc849 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -69,10 +69,10 @@ stdenvNoCC.mkDerivation {
     ${lib.optionalString hostPlatform.isLinux ''
       cp -r bin $out/bin
       mkdir -p $out/share/cursor
-      
+
       # Copy icon
       install -Dm 644 ${appimageContents}/co.anysphere.cursor.png -t $out/share/icons/hicolor/256x256/apps/
-      
+
       # Copy desktop file
       install -Dm 644 ${appimageContents}/cursor.desktop -t $out/share/applications/
 
@@ -107,7 +107,7 @@ stdenvNoCC.mkDerivation {
       version=$(curl -s "https://download.cursor.sh/latest-versions.json" | jq -r '.latestVers.main.ver')
       buildId=$(curl -s "https://download.cursor.sh/latest-versions.json" | jq -r '.latestVers.main.buildId')
       baseUrl="https://downloads.cursor.com/production/$buildId"
-      
+
       currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')
 
       if [[ "$version" != "$currentVersion" ]]; then
