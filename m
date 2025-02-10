From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-icon-theme: fix build
Date: Mon, 10 Feb 2025 09:13:26 +0000
Message-ID: <380843.patch.61e539c4ba0b@nixpkgs.nixlore.dev>
In-Reply-To: <380843@nixpkgs.nixlore.dev>
References: <380843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380843/commits/61e539c4ba0b02c037a395e86505deaa94e522a5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix b/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix
index 2f15e0f1f195..8c44914e7bb5 100644
--- a/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix
+++ b/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix
@@ -29,7 +29,9 @@ stdenvNoCC.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
+  # Remove broken symbolic link(https://github.com/linuxdeepin/developer-center/issues/11245)
   preFixup = ''
+    rm $out/share/icons/bloom/actions/24/{draw-triangle1.svg,draw-triangle2.svg,draw-triangle3.svg,draw-triangle4.svg}
     for theme in $out/share/icons/*; do
       gtk-update-icon-cache $theme
     done
