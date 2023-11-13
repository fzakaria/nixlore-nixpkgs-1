From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplinapp-desktop: update to version 2.12.19 and add updater.sh
Date: Mon, 13 Nov 2023 18:44:10 +0000
Message-ID: <267268.patch.0e519daf71c1@nixpkgs.nixlore.dev>
In-Reply-To: <267268@nixpkgs.nixlore.dev>
References: <267268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267268/commits/0e519daf71c1c4b9e866558525d9a3e4e73af7e9
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/joplin-desktop/default.nix           | 18 ++++++++++---
 .../misc/joplin-desktop/updater.sh            | 25 +++++++++++++++++++
 2 files changed, 39 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/misc/joplin-desktop/updater.sh

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index e993b085aec3..0f36ea3a5c67 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, appimageTools, fetchurl, makeWrapper, undmg }:
+{ lib, stdenv, appimageTools, fetchurl, makeWrapper, undmg , imagemagick}:
 
 let
   pname = "joplin-desktop";
-  version = "2.12.18";
+  version = "2.12.19";
 
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
@@ -16,7 +16,7 @@ let
   src = fetchurl {
     url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}${suffix}";
     sha256 = {
-      x86_64-linux = "1fwcqgqni7d9x0prdy3p8ccc5lzgn57rhph4498vs1q40kyq8823";
+      x86_64-linux = "sha256-wYuOeVL+uhP5hoBS9kHDEFYUGI0zXWWJM/OeOjuy508=";
       x86_64-darwin = "sha256-atd7nkefLvilTq39nTLbXQhm1zzBCHOLL7MRJwlTSMk=";
       aarch64-darwin = "sha256-xiWXD+ULSVJ80uruYz0uRFkDRT1QOUd6FSWDKK9yLMc=";
     }.${system} or throwSystem;
@@ -26,6 +26,8 @@ let
     inherit pname version src;
   };
 
+  passthru.updateScript = ./updater.sh;
+
   meta = with lib; {
     description = "An open source note taking and to-do application with synchronisation capabilities";
     longDescription = ''
@@ -57,9 +59,17 @@ let
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}"
       install -Dm444 ${appimageContents}/@joplinapp-desktop.desktop -t $out/share/applications
       install -Dm444 ${appimageContents}/@joplinapp-desktop.png -t $out/share/pixmaps
+
+      for size in 16 24 32 48 64 128 256 512; do
+        sz="$size"x"$size"
+        mkdir -p $out/share/icons/hicolor/$sz/apps
+        ${imagemagick}/bin/convert -resize $sz ${appimageContents}/@joplinapp-desktop.png \
+          $out/share/icons/hicolor/$sz/apps/joplinapp-desktop.png
+      done
+
       substituteInPlace $out/share/applications/@joplinapp-desktop.desktop \
         --replace 'Exec=AppRun' 'Exec=${pname}' \
-        --replace 'Icon=joplin' "Icon=@joplinapp-desktop"
+        --replace 'Icon=joplin' "Icon=joplinapp-desktop"
     '';
   };
 
diff --git a/pkgs/applications/misc/joplin-desktop/updater.sh b/pkgs/applications/misc/joplin-desktop/updater.sh
new file mode 100644
index 000000000000..93e137edf83b
--- /dev/null
+++ b/pkgs/applications/misc/joplin-desktop/updater.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p wget jq common-updater-scripts
+set -eo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+new_version="$(wget -qO - "https://api.github.com/repos/laurent22/joplin/releases/latest" | grep -Po '"tag_name": ?"v\K.*?(?=")')"
+old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+  echo "Already up to date!"
+  exit 0
+fi
+
+x64linux=("AppImage" "x86_64-linux")
+x64darwin=("dmg" "x86_64-darwin")
+aarch64darwin=("arm64" "aarch64-darwin")
+suffix=("x64linux" "x64darwin" "aarch64darwin")
+
+for platform in "${suffix[@]}"; do
+  declare -n array="$platform"
+  arch=$(echo ${array[1]} | cut -d '-' -f1)
+  dlUrl="$(wget -qO - 'https://api.github.com/repos/laurent22/joplin/releases/latest' | jq -r '.assets[] | select (.name|test("${array[0]}")) | .browser_download_url')"
+  latestSha="$(nix-prefetch-url $dlUrl)"
+  update-source-version joplin-desktop "${new_version//v}" "$latestSha" --system=${array[1]}
+done
