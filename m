From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Mon, 13 Jan 2025 20:05:44 +0000
Message-ID: <373539.patch.44d4108117b6@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539/commits/44d4108117b6a0d6c0345c2700ee348e794f77ad
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://github.com/jellyfin/jellyfin-media-player/pull/771
---
 .../applications/video/jellyfin-media-player/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
index 174cb55de29d..88f9cfd353a7 100644
--- a/pkgs/applications/video/jellyfin-media-player/default.nix
+++ b/pkgs/applications/video/jellyfin-media-player/default.nix
@@ -82,7 +82,14 @@ mkDerivation rec {
     ln -s ${jellyfin-web}/share/jellyfin-web .
   '';
 
-  postInstall = lib.optionalString stdenv.isDarwin ''
+  postInstall = ''
+    # Upstream PR: https://github.com/jellyfin/jellyfin-media-player/pull/771
+    substituteInPlace \
+        "$out/share/applications/com.github.iwalton3.jellyfin-media-player.desktop" \
+        --replace-fail \
+        StartupWMClass=com.github.iwalton3.jellyfin-media-player \
+        StartupWMClass=jellyfinmediaplayer
+  '' + lib.optionalString stdenv.isDarwin ''
     mkdir -p $out/bin $out/Applications
     mv "$out/Jellyfin Media Player.app" $out/Applications
     ln -s "$out/Applications/Jellyfin Media Player.app/Contents/MacOS/Jellyfin Media Player" $out/bin/jellyfinmediaplayer
