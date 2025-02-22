From: "Linghao Zhang" <linghao.zhang@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golden-cheetah-bin: correctly (unset) env variable in .desktop file
Date: Sat, 22 Feb 2025 08:45:39 +0000
Message-ID: <384178.patch.daec02141c55@nixpkgs.nixlore.dev>
In-Reply-To: <384178@nixpkgs.nixlore.dev>
References: <384178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384178/commits/daec02141c5524ec516caa3e3a647598e27a373a
X-GitHub-Login: zoenglinghou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current desktop file does not work with gio launch or popular dmenu
implementations.

To correctly set QT_PLUGIN_PATH in the desktop file, we need to prefix
the Exec entry with the env command.
---
 pkgs/by-name/go/golden-cheetah-bin/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/golden-cheetah-bin/linux.nix b/pkgs/by-name/go/golden-cheetah-bin/linux.nix
index 01c5a7e71af3..11a13e5f461b 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/linux.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/linux.nix
@@ -30,7 +30,7 @@ appimageTools.wrapType2 rec {
     mkdir -p $out/share/pixmaps
     cp ${appimageContents}/GoldenCheetah.desktop $out/share/applications/
     substituteInPlace $out/share/applications/GoldenCheetah.desktop --replace-fail \
-      "Exec=GoldenCheetah" "Exec=QT_PLUGIN_PATH= GoldenCheetah"
+      "Exec=GoldenCheetah" "Exec=env QT_PLUGIN_PATH= GoldenCheetah"
     cp ${appimageContents}/gc.png $out/share/pixmaps/
   '';
   meta = {
