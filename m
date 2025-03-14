From: "Toma" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var"
Date: Fri, 14 Mar 2025 21:09:49 +0000
Message-ID: <389939.patch.e117e6dd3c6a@nixpkgs.nixlore.dev>
In-Reply-To: <389939@nixpkgs.nixlore.dev>
References: <389939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389939/commits/e117e6dd3c6a693f2bf3860d05c54d98ce77fd90
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5c4803c56ea118ba52353635e0826b88d03b501e.
---
 pkgs/development/tools/electron/binary/generic.nix | 3 +--
 pkgs/development/tools/electron/wrapper.nix        | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 60deec1bfd32..fc3c38e5b73a 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -155,8 +155,7 @@ let
 
     preFixup = ''
       makeWrapper "$out/libexec/electron/electron" $out/bin/electron \
-        "''${gappsWrapperArgs[@]}" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+        "''${gappsWrapperArgs[@]}"
     '';
 
     postFixup = ''
diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
index 93fb9301eea4..412596a0629b 100644
--- a/pkgs/development/tools/electron/wrapper.nix
+++ b/pkgs/development/tools/electron/wrapper.nix
@@ -29,9 +29,8 @@ stdenv.mkDerivation {
   buildCommand = ''
     gappsWrapperArgsHook
     mkdir -p $out/bin
-    makeShellWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
+    makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
       "''${gappsWrapperArgs[@]}" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set CHROME_DEVEL_SANDBOX $out/libexec/electron/chrome-sandbox
 
     ln -s ${electron-unwrapped}/libexec $out/libexec
