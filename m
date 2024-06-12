From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: add flag for debug build
Date: Wed, 12 Jun 2024 22:32:34 +0000
Message-ID: <319404.patch.620818fd47b0@nixpkgs.nixlore.dev>
In-Reply-To: <319404@nixpkgs.nixlore.dev>
References: <319404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319404/commits/620818fd47b02cd664ea263c515e19e8e8c23106
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add withDebugBuild flag that creates a debug build of river and does not
strip symbols.
---
 pkgs/by-name/ri/river/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index 886ec6a18d08..af6b978cf940 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -18,6 +18,7 @@
 , zig_0_12
 , withManpages ? true
 , xwaylandSupport ? true
+, withDebugBuild ? false
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,11 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optional xwaylandSupport libX11;
 
   dontConfigure = true;
+  dontStrip = withDebugBuild;
 
-  zigBuildFlags = [
+  zigBuildFlags = with lib; [
     "--system"
     "${finalAttrs.deps}"
-  ] ++ lib.optional withManpages "-Dman-pages" ++ lib.optional xwaylandSupport "-Dxwayland";
+  ] ++ optional withManpages "-Dman-pages" ++ optional xwaylandSupport "-Dxwayland" ++ optional withDebugBuild "-Doptimize=Debug";
 
   postInstall = ''
     install contrib/river.desktop -Dt $out/share/wayland-sessions
