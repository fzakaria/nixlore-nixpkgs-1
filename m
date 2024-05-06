From: "Milo Moisson" <milomoisson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] figma-linux: pass wrapper gapps arguments directly
Date: Mon, 06 May 2024 00:04:02 +0000
Message-ID: <309406.patch.fb609d558bdc@nixpkgs.nixlore.dev>
In-Reply-To: <309406@nixpkgs.nixlore.dev>
References: <309406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309406/commits/fb609d558bdc475755dc138015fe42d02a403406
X-GitHub-Login: mrnossiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this avoids double wrapping the `figma-linux` binary
---
 pkgs/applications/graphics/figma-linux/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/figma-linux/default.nix b/pkgs/applications/graphics/figma-linux/default.nix
index 0cfc784789eb..3ddbf0713539 100644
--- a/pkgs/applications/graphics/figma-linux/default.nix
+++ b/pkgs/applications/graphics/figma-linux/default.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
+  # Instead of double wrapping the binary, simply pass the `gappsWrapperArgs`
+  # to `makeWrapper` directly
+  dontWrapGApps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -67,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r usr/* $out
 
     wrapProgramShell $out/bin/figma-linux \
+      "''${gappsWrapperArgs[@]}" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
 
     runHook postInstall
