From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mygui: refactor
Date: Fri, 04 Jul 2025 23:58:39 +0000
Message-ID: <422562.patch.e30b6c889c04@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562/commits/e30b6c889c04697e8447f7f6cfdf897eb0839dde
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes a wide `with` scope, replaces `rec` with `finalAttrs`, adopts the package and adds a `meta.changelog` entry.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/my/mygui/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/my/mygui/package.nix b/pkgs/by-name/my/mygui/package.nix
index 90b53cb5ef6e..2bf15b582ceb 100644
--- a/pkgs/by-name/my/mygui/package.nix
+++ b/pkgs/by-name/my/mygui/package.nix
@@ -19,14 +19,17 @@
 let
   renderSystem = if withOgre then "3" else "4";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mygui";
   version = "3.4.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "MyGUI";
     repo = "mygui";
-    rev = "MyGUI${version}";
+    tag = "MyGUI${finalAttrs.version}";
     hash = "sha256-qif9trHgtWpYiDVXY3cjRsXypjjjgStX8tSWCnXhXlk=";
   };
 
@@ -62,16 +65,21 @@ stdenv.mkDerivation rec {
 
   # Tools are disabled due to compilation failures.
   cmakeFlags = [
-    "-DMYGUI_BUILD_TOOLS=OFF"
-    "-DMYGUI_BUILD_DEMOS=OFF"
-    "-DMYGUI_RENDERSYSTEM=${renderSystem}"
-    "-DMYGUI_DONT_USE_OBSOLETE=ON"
+    (lib.cmakeBool "MYGUI_BUILD_DEMOS" false)
+    (lib.cmakeBool "MYGUI_BUILD_TOOLS" false)
+    (lib.cmakeBool "MYGUI_DONT_USE_OBSOLETE" true)
+    (lib.cmakeFeature "MYGUI_RENDERSYSTEM" renderSystem)
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://mygui.info/";
+    changelog = "https://github.com/MyGUI/mygui/releases/tag/MyGUI${finalAttrs.version}";
     description = "Library for creating GUIs for games and 3D applications";
-    license = licenses.mit;
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ sigmasquadron ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+
+    # error: implicit instantiation of undefined template 'std::char_traits'
+    badPlatforms = lib.platforms.darwin;
   };
-}
+})
