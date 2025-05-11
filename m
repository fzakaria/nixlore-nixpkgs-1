From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "code-cursor: use chromium's inbuilt x11wayland renderer by defaullt"
Date: Sun, 11 May 2025 11:29:24 +0000
Message-ID: <406148.patch.7e830d4b31c0@nixpkgs.nixlore.dev>
In-Reply-To: <406148@nixpkgs.nixlore.dev>
References: <406148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406148/commits/7e830d4b31c0595f9cb79e7afff2de63db320721
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8ceaa4acec7ac3111b118bc7245a18450d9033af.

This is just bad and not intended behaviour.

`x11` is the default, and setting this to "auto" means Electron will choose the platform to run automatically (potentially switching to use Wayland backend).

if an user does not want to run this app on Wayland they should unset `NIXOS_OZONE_WL` instead.

General distro wide (NixOS) expectation is that `NIXOS_OZONE_WL` will make all electron apps use Wayland backend. and this contradicts that.

If the idea is to force X11, due to upstream not having proper Wayland support, this whole line should be removed instead.
https://github.com/NixOS/nixpkgs/pull/401864/files#r2083493979
---
 pkgs/by-name/co/code-cursor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index c37d700c0bba..2e37479f805f 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -163,7 +163,7 @@ stdenvNoCC.mkDerivation {
 
       wrapProgram $out/bin/cursor \
         --add-flags "--update=false" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=x11 --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
         --add-flags ${lib.escapeShellArg commandLineArgs}
     ''}
 
