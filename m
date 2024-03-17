From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: Add a test
Date: Sun, 17 Mar 2024 03:17:42 +0000
Message-ID: <296560.patch.68b7ea56d2e2@nixpkgs.nixlore.dev>
In-Reply-To: <296560@nixpkgs.nixlore.dev>
References: <296560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296560/commits/68b7ea56d2e2090b199a98f57e2504588708f27c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it quicker to test that discord launches.

Can't be run inside a derivation because discord requires internet.

`nix run ".#discord.test-run-in-sway" --impure`
---
 .../instant-messengers/discord/linux.nix      | 57 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 8d745b0bd81e..3cb4a8208171 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -51,12 +51,16 @@
   libappindicator-gtk3,
   libdbusmenu,
   writeScript,
+  writeScriptBin,
   python3,
   runCommand,
   libunity,
   speechd-minimal,
   wayland,
   branch,
+  sway,
+  jq,
+  procps,
   withOpenASAR ? false,
   openasar,
   withVencord ? false,
@@ -80,7 +84,7 @@ let
       '';
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: rec {
   inherit
     pname
     version
@@ -219,5 +223,54 @@ stdenv.mkDerivation rec {
       version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
       update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
     '';
+    test-run-in-sway = writeScriptBin "discord-in-sway" ''
+      #! /usr/bin/env nix-shell
+      #! nix-shell -i bash -p bash sway dbus procps
+      # shellcheck shell=bash
+      set -xeu
+
+      export NIXOS_OZONE_WL=1
+      export WLR_BACKENDS=headless
+      export WLR_HEADLESS_OUTPUTS=1
+      export WLR_LIBINPUT_NO_DEVICES=1
+
+      export tempdir=$(mktemp -d)
+
+      export XDG_RUNTIME_DIR=$tempdir
+      export HOME=$tempdir
+      export SWAYSOCK=$tempdir/sway_discord.sock
+      sdconf=$tempdir/swaydiscordconfig
+
+      rm -f "$SWAYSOCK"
+      touch "$sdconf"
+
+      # shellcheck disable=SC2317
+      function cleanup {
+          pgrep -f "$sdconf" | xargs -r kill
+          # Can't remove, is busy...
+          # rm: cannot remove '/run/user/1000/tmp.Yt9aLBLszq/gvfs': Device or resource busy
+          # rm: cannot remove '/run/user/1000/tmp.Yt9aLBLszq/doc/by-app': Operation not permitted
+          # rm -rf "$tempdir"
+      }
+
+      trap cleanup EXIT
+
+      dbus-launch --config-file=${dbus}/share/dbus-1/session.conf \
+        sway --config "$sdconf" &
+
+      sleep 5
+      swaymsg exec "${finalAttrs.finalPackage}/bin/${binaryName}"
+
+      sub=$(timeout 15s swaymsg --socket "$SWAYSOCK" -t subscribe '["window"]')
+
+      sleep 10
+
+      if [[ "$(echo "$sub" | jq -r '.container | .app_id')" == discord ]]; then
+          kill "$(jq '.container | .pid' <<< "$sub")"
+          exit 0
+      else
+          exit 1
+      fi
+    '';
   };
-}
+})
