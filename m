From: "jasper-at-windswept" <jasper@windswept.digital>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: restore xorgserver dep to herbstluftwm
Date: Wed, 17 Jul 2024 09:50:45 +0000
Message-ID: <327875.patch.b711d944bd16@nixpkgs.nixlore.dev>
In-Reply-To: <327875@nixpkgs.nixlore.dev>
References: <327875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327875/commits/b711d944bd16764739487a5225e4a21c0529400c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/herbstluftwm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index a67588fea1fd..825ae0de85e4 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, cmake, pkg-config, python3, libX11, libXext, libXinerama, libXrandr, libXft, libXrender, libXdmcp, libXfixes, freetype, asciidoc
-, xdotool, xorg, xsetroot, xterm, runtimeShell
+, xdotool, xorgserver, xsetroot, xterm, runtimeShell
 , fetchpatch
 , nixosTests }:
 
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
   nativeCheckInputs = [
     (python3.withPackages (ps: with ps; [ ewmh pytest xlib ]))
     xdotool
-    xorg.xvfb
+    xorgserver
     xsetroot
     xterm
     python3.pkgs.pytestCheckHook
