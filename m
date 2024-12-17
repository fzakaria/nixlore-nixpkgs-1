From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlink-twitch-gui-bin: add wayland support with nwjs flags
Date: Tue, 17 Dec 2024 20:00:05 +0000
Message-ID: <365980.patch.14135189f7d4@nixpkgs.nixlore.dev>
In-Reply-To: <365980@nixpkgs.nixlore.dev>
References: <365980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365980/commits/14135189f7d4aa8af5bc19bc5878a57125093ac7
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/streamlink-twitch-gui/bin.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index dbcad3276b54..fa504de94fb2 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
 , nspr
 , xorg
 , streamlink
+, buildPackages
 }:
 let
   basename = "streamlink-twitch-gui";
@@ -79,7 +80,7 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     libXtst
     makeWrapper
-    wrapGAppsHook3
+    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
   ];
 
   buildInputs = [ streamlink ];
@@ -107,6 +108,7 @@ stdenv.mkDerivation rec {
     gappsWrapperArgs+=(
       --add-flags "--no-version-check" \
       --prefix LD_LIBRARY_PATH : ${runtimeLibs} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true}}" \
       --prefix PATH : ${runtimeBins}
     )
   '';
