From: "tofixrs" <tofix.rs@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mygui: 3.4.2 -> 3.4.3
Date: Thu, 23 May 2024 16:15:55 +0000
Message-ID: <314030.patch.8e80bc70b31e@nixpkgs.nixlore.dev>
In-Reply-To: <314030@nixpkgs.nixlore.dev>
References: <314030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314030/commits/8e80bc70b31e86a0c32dd41ba436b79e783255fa
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mygui/default.nix  | 24 +++++++++----------
 .../libraries/mygui/disable-framework.patch   |  8 +++----
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/mygui/default.nix b/pkgs/development/libraries/mygui/default.nix
index c785e640ccb0..c31ba9ec87bf 100644
--- a/pkgs/development/libraries/mygui/default.nix
+++ b/pkgs/development/libraries/mygui/default.nix
@@ -5,14 +5,15 @@
 , pkg-config
 , boost
 , freetype
-, libuuid
-, ois
 , withOgre ? false
+, withTools ? false
 , ogre
 , libGL
 , libGLU
-, libX11
 , Cocoa
+, SDL2
+, SDL2_image
+, zlib
 }:
 
 let
@@ -20,13 +21,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mygui";
-  version = "3.4.2";
+  version = "3.4.3";
 
   src = fetchFromGitHub {
     owner = "MyGUI";
     repo = "mygui";
     rev = "MyGUI${version}";
-    hash = "sha256-yBV0ImOFJlqBPqqOjXYe4SFO2liSGZCEwvehED5Ubj4=";
+    hash = "sha256-qif9trHgtWpYiDVXY3cjRsXypjjjgStX8tSWCnXhXlk=";
   };
 
   patches = [
@@ -39,25 +40,24 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    boost
+    SDL2
+    SDL2_image
     freetype
-    libuuid
-    ois
+    zlib
   ] ++ lib.optionals withOgre [
     ogre
+    boost
   ] ++ lib.optionals (!withOgre && stdenv.isLinux) [
     libGL
     libGLU
-  ] ++ lib.optionals stdenv.isLinux [
-    libX11
   ] ++ lib.optionals stdenv.isDarwin [
     Cocoa
   ];
 
-  # Tools are disabled due to compilation failures.
   cmakeFlags = [
-    "-DMYGUI_BUILD_TOOLS=OFF"
+    "-DMYGUI_BUILD_TOOLS=${if withTools then "ON" else "OFF"}"
     "-DMYGUI_BUILD_DEMOS=OFF"
+    "-DMYGUI_INSTALL_TOOLS=${if withTools then "ON" else "OFF"}"
     "-DMYGUI_RENDERSYSTEM=${renderSystem}"
   ];
 
diff --git a/pkgs/development/libraries/mygui/disable-framework.patch b/pkgs/development/libraries/mygui/disable-framework.patch
index d497c862ac8a..498df49d8dc7 100644
--- a/pkgs/development/libraries/mygui/disable-framework.patch
+++ b/pkgs/development/libraries/mygui/disable-framework.patch
@@ -1,11 +1,11 @@
 diff --git a/CMake/Utils/MyGUIConfigTargets.cmake b/CMake/Utils/MyGUIConfigTargets.cmake
-index 7e279c986..b33f097c0 100644
+index 871ef84..6a594cf 100644
 --- a/CMake/Utils/MyGUIConfigTargets.cmake
 +++ b/CMake/Utils/MyGUIConfigTargets.cmake
-@@ -418,15 +418,6 @@ function(mygui_config_lib PROJECTNAME)
- 		if (CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang" OR CMAKE_CXX_COMPILER_ID MATCHES "Intel")
+@@ -421,15 +421,6 @@ function(mygui_config_lib PROJECTNAME)
  			# add GCC visibility flags to shared library build
- 			set_target_properties(${PROJECTNAME} PROPERTIES COMPILE_FLAGS "${MYGUI_GCC_VISIBILITY_FLAGS}")
+ 			target_compile_options(${PROJECTNAME} PRIVATE ${MYGUI_GCC_VISIBILITY_OPTIONS})
+ 			target_compile_definitions(${PROJECTNAME} PRIVATE ${MYGUI_GCC_VISIBILITY_DEFINITIONS})
 -			if (APPLE)
 -				# deal with Mac OS X's framework system
 -				set_target_properties(${PROJECTNAME} PROPERTIES FRAMEWORK TRUE)
