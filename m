From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openrw: cleanup
Date: Wed, 12 Mar 2025 22:46:33 +0000
Message-ID: <389379.patch.6a9d3e88b31c@nixpkgs.nixlore.dev>
In-Reply-To: <389379@nixpkgs.nixlore.dev>
References: <389379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389379/commits/6a9d3e88b31c5976b18912aeebbac71ad1db0582
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrw/package.nix | 46 ++++++++++++++++++------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/op/openrw/package.nix b/pkgs/by-name/op/openrw/package.nix
index f19a44e81693..b1d40a947644 100644
--- a/pkgs/by-name/op/openrw/package.nix
+++ b/pkgs/by-name/op/openrw/package.nix
@@ -2,18 +2,24 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
   ninja,
-  sfml,
-  libGLU,
-  libGL,
+
+  # buildInputs
+  SDL2,
+  boost,
   bullet,
+  ffmpeg_6,
   glm,
+  libGL,
+  libGLU,
   libmad,
   openal,
-  SDL2,
-  boost,
-  ffmpeg_6,
+  sfml,
+
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
@@ -24,13 +30,13 @@ stdenv.mkDerivation {
     owner = "rwengine";
     repo = "openrw";
     rev = "556cdfbbf1fb5b3ddef5e43f36e97976be0252fc";
-    hash = "sha256-NYn89KGMITccVdqGo7NUS45HxXGurR9QDbVKEagjFqk=";
     fetchSubmodules = true;
+    hash = "sha256-NYn89KGMITccVdqGo7NUS45HxXGurR9QDbVKEagjFqk=";
   };
 
   postPatch = lib.optional (stdenv.cc.isClang && (lib.versionAtLeast stdenv.cc.version "9")) ''
     substituteInPlace cmake_configure.cmake \
-      --replace 'target_link_libraries(rw_interface INTERFACE "stdc++fs")' ""
+      --replace-fail 'target_link_libraries(rw_interface INTERFACE "stdc++fs")' ""
   '';
 
   nativeBuildInputs = [
@@ -39,28 +45,32 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    sfml
-    libGLU
-    libGL
+    SDL2
+    boost
     bullet
+    ffmpeg_6
     glm
+    libGL
+    libGLU
     libmad
     openal
-    SDL2
-    boost
-    ffmpeg_6
+    sfml
   ];
 
-  meta = with lib; {
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
     description = "Unofficial open source recreation of the classic Grand Theft Auto III game executable";
     homepage = "https://github.com/rwengine/openrw";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3;
     longDescription = ''
       OpenRW is an open source re-implementation of Rockstar Games' Grand Theft
       Auto III, a classic 3D action game first published in 2001.
     '';
-    maintainers = with maintainers; [ kragniz ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ kragniz ];
+    platforms = lib.platforms.all;
     mainProgram = "rwgame";
   };
 }
