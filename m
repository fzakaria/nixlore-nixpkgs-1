From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electronplayer: drop
Date: Tue, 17 Dec 2024 15:28:09 +0000
Message-ID: <365924.patch.411a5e2f26c6@nixpkgs.nixlore.dev>
In-Reply-To: <365924@nixpkgs.nixlore.dev>
References: <365924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365924/commits/411a5e2f26c63d93b1607ca4c0a8ba06fc6962a1
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ElectronPlayer had been unmaintained and its repository archived since October 28, 2024.

It evidently had already been struggling to function for years, judging by [the section titled
"The Pain of Widevine"](https://github.com/oscartbeaumont/ElectronPlayer/blob/master/README.md#the-pain-of-widevine)
in its README file, and the last commit dates from October 9, 2021, over three years before the
repository was archived.

All in all, it is a dead project that had been broken for years, and we shouldn't continue to
support it in 25.05.
---
 .../video/electronplayer/electronplayer.nix   | 36 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/video/electronplayer/electronplayer.nix

diff --git a/pkgs/applications/video/electronplayer/electronplayer.nix b/pkgs/applications/video/electronplayer/electronplayer.nix
deleted file mode 100644
index a11c8555e76c..000000000000
--- a/pkgs/applications/video/electronplayer/electronplayer.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  appimageTools,
-  lib,
-  fetchurl,
-}:
-let
-  pname = "electronplayer";
-  version = "2.0.8";
-
-  #TODO: remove the -rc4 from the tag in the url when possible
-  src = fetchurl {
-    url = "https://github.com/oscartbeaumont/ElectronPlayer/releases/download/v${version}-rc4/${pname}-${version}.AppImage";
-    sha256 = "wAsmSFdbRPnYnDyWQSbtyj+GLJLN7ibksUE7cegfkhI=";
-  };
-
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=ElectronPlayer'
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
-
-  meta = with lib; {
-    description = "Electron based web video services player";
-    mainProgram = "electronplayer";
-    homepage = "https://github.com/oscartbeaumont/ElectronPlayer";
-    license = licenses.mit;
-    maintainers = with maintainers; [ extends ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8bcab1c543e9..ede470dc6962 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -327,6 +327,7 @@ mapAliases {
 
   edUnstable = throw "edUnstable was removed; use ed instead"; # Added 2024-07-01
   elasticsearch7Plugins = elasticsearchPlugins;
+  electronplayer = throw "'electronplayer' has been removed as it had been discontinued upstream since October 2024"; # Added 2024-12-17
 
   element-desktop-wayland = throw "element-desktop-wayland has been removed. Consider setting NIXOS_OZONE_WL=1 via 'environment.sessionVariables' instead"; # Added 2024-12-17
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c83fa3e94c3..deefeb06c4cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2277,8 +2277,6 @@ with pkgs;
 
   eddy = libsForQt5.callPackage ../applications/graphics/eddy { };
 
-  electronplayer = callPackage ../applications/video/electronplayer/electronplayer.nix { };
-
   element-web = callPackage ../by-name/el/element-web/package.nix {
     conf = config.element-web.conf or { };
   };
