From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Reapply "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var"
Date: Fri, 14 Mar 2025 21:20:52 +0000
Message-ID: <389943.patch.ba2baeab9635@nixpkgs.nixlore.dev>
In-Reply-To: <389943@nixpkgs.nixlore.dev>
References: <389943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389943/commits/ba2baeab9635be5be48756adc95dbd81412cdfc1
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d23ea9bacd051420378a3de780ac89b6afac7c3e.
---
 pkgs/development/tools/electron/binary/generic.nix | 3 ++-
 pkgs/development/tools/electron/wrapper.nix        | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index fc3c38e5b73a..60deec1bfd32 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -155,7 +155,8 @@ let
 
     preFixup = ''
       makeWrapper "$out/libexec/electron/electron" $out/bin/electron \
-        "''${gappsWrapperArgs[@]}"
+        "''${gappsWrapperArgs[@]}" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
     '';
 
     postFixup = ''
diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
index 412596a0629b..93fb9301eea4 100644
--- a/pkgs/development/tools/electron/wrapper.nix
+++ b/pkgs/development/tools/electron/wrapper.nix
@@ -29,8 +29,9 @@ stdenv.mkDerivation {
   buildCommand = ''
     gappsWrapperArgsHook
     mkdir -p $out/bin
-    makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
+    makeShellWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
       "''${gappsWrapperArgs[@]}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set CHROME_DEVEL_SANDBOX $out/libexec/electron/chrome-sandbox
 
     ln -s ${electron-unwrapped}/libexec $out/libexec
