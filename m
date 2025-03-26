From: "ioitiki" <andymalkin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix formatting issues
Date: Wed, 26 Mar 2025 06:01:41 +0000
Message-ID: <393308.patch.e8869689518d@nixpkgs.nixlore.dev>
In-Reply-To: <393308@nixpkgs.nixlore.dev>
References: <393308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393308/commits/e8869689518d595529ce6245c1eb102b3546c6e4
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
