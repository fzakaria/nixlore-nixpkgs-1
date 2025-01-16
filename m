From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] osu-lazer{,-bin}: add native Wayland option
Date: Thu, 16 Jan 2025 19:08:15 +0000
Message-ID: <374362.patch.d29c34394cf7@nixpkgs.nixlore.dev>
In-Reply-To: <374362@nixpkgs.nixlore.dev>
References: <374362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374362/commits/d29c34394cf73d3eb983a370898d819c64e08efa
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/363908
Link: https://github.com/ppy/osu/discussions/22651
(cherry picked from commit 4a6cfdf711eb79c8d539adee9dc758ab06402401)
---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 4 ++++
 pkgs/by-name/os/osu-lazer/package.nix     | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index bd7ac6385e8d..df8073a3ae2f 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -5,6 +5,7 @@
   fetchzip,
   appimageTools,
   makeWrapper,
+  nativeWayland ? false,
 }:
 
 let
@@ -91,8 +92,11 @@ else
       ''
         . ${makeWrapper}/nix-support/setup-hook
         mv -v $out/bin/${pname} $out/bin/osu!
+
         wrapProgram $out/bin/osu! \
+          ${lib.optionalString nativeWayland "--set SDL_VIDEODRIVER wayland"} \
           --set OSU_EXTERNAL_UPDATE_PROVIDER 1
+
         install -m 444 -D ${contents}/osu!.desktop -t $out/share/applications
         for i in 16 32 48 64 96 128 256 512 1024; do
           install -D ${contents}/osu!.png $out/share/icons/hicolor/''${i}x$i/apps/osu!.png
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index eddb2a74cbc2..9b1e9dc82662 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -16,6 +16,7 @@
   xorg,
   udev,
   vulkan-loader,
+  nativeWayland ? false,
 }:
 
 buildDotnetModule rec {
@@ -69,6 +70,7 @@ buildDotnetModule rec {
     runHook preFixup
 
     wrapProgram $out/bin/osu! \
+      ${lib.optionalString nativeWayland "--set SDL_VIDEODRIVER wayland"} \
       --set OSU_EXTERNAL_UPDATE_PROVIDER 1
 
     for i in 16 32 48 64 96 128 256 512 1024; do
