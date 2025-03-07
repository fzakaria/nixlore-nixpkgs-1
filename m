From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var
Date: Fri, 07 Mar 2025 22:13:52 +0000
Message-ID: <388063.patch.d8ae4cb1f8b7@nixpkgs.nixlore.dev>
In-Reply-To: <388063@nixpkgs.nixlore.dev>
References: <388063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388063/commits/d8ae4cb1f8b7da4a490c544484c6258155e7c631
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
