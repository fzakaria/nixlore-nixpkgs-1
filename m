From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] remove unnecessary darwin dependency and refactor buildStep modification into makeFlags
Date: Thu, 13 Mar 2025 01:35:35 +0000
Message-ID: <389411.patch.5ce205deeb9d@nixpkgs.nixlore.dev>
In-Reply-To: <389411@nixpkgs.nixlore.dev>
References: <389411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389411/commits/5ce205deeb9d85aae0e96cd19ad9a007b2864acf
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbarlua/package.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sb/sbarlua/package.nix b/pkgs/by-name/sb/sbarlua/package.nix
index 14a550e176fb..0096274a137a 100644
--- a/pkgs/by-name/sb/sbarlua/package.nix
+++ b/pkgs/by-name/sb/sbarlua/package.nix
@@ -1,15 +1,16 @@
 {
   lua54Packages,
   gcc,
-  darwin,
   fetchFromGitHub,
   readline,
   lib,
   ...
 }:
-lua54Packages.buildLuaPackage {
+let
   name = "sbarlua";
-  pname = "sbarlua";
+in lua54Packages.buildLuaPackage {
+  inherit name;
+  pname = name;
   version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
@@ -21,20 +22,16 @@ lua54Packages.buildLuaPackage {
 
   buildInputs = [
     gcc
-    darwin.apple_sdk.frameworks.CoreFoundation
     readline
   ];
 
-  installPhase = ''
-    mkdir -p $out/lib/lua/5.4/
-    cp bin/sketchybar.so $out/lib/lua/5.4
-  '';
+  makeFlags = [ "INSTALL_DIR=$(out)/lib/lua/${lua54Packages.lua.luaversion}" ];
 
-  meta = {
-    description = "Lua bindings for configuring Sketchybar macOS Window Manager";
+  meta = with lib; {
+    description = "Lua bindings for configuring Sketchybar macOS menu bar";
     homepage = "https://github.com/FelixKratz/SbarLua";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ amusingimpala75 ];
-    platforms = lib.platforms.darwin;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ amusingimpala75 ];
+    platforms = platforms.darwin;
   };
 }
