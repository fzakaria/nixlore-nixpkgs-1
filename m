From: "BENDI" <dev@bendipowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: Added the option to load OpenFX plugins
Date: Fri, 30 Aug 2024 20:06:54 +0000
Message-ID: <338464.patch.1ce99b5a7ba1@nixpkgs.nixlore.dev>
In-Reply-To: <338464@nixpkgs.nixlore.dev>
References: <338464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338464/commits/1ce99b5a7ba1f9b4796bf6a77c159f5fa3e30a39
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/davinci-resolve/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 7bde503bd7ae..0e3142dbbbb4 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -24,6 +24,7 @@
 , copyDesktopItems
 , jq
 
+, ofxPlugins ? []
 , studioVariant ? false
 
 , common-updater-scripts
@@ -250,6 +251,7 @@ buildFHSEnv {
     export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
     export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci}/libs
+    export OFX_PLUGIN_PATH="$OFX_PLUGIN_PATH:${lib.concatStringsSep ":" ofxPlugins}"
     ${davinci}/bin/resolve
     ''
   }";
