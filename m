From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrift: fix cross build, misc. cleanup
Date: Mon, 13 Jan 2025 14:32:06 +0000
Message-ID: <373467.patch.0b54253e9ff6@nixpkgs.nixlore.dev>
In-Reply-To: <373467@nixpkgs.nixlore.dev>
References: <373467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373467/commits/0b54253e9ff66a23683bd8f1be8ce97a0d111e88
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdrift/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vd/vdrift/package.nix b/pkgs/by-name/vd/vdrift/package.nix
index 98771524fb5d..0d976def8333 100644
--- a/pkgs/by-name/vd/vdrift/package.nix
+++ b/pkgs/by-name/vd/vdrift/package.nix
@@ -34,6 +34,11 @@ let
       sha256 = "sha256-DrzRF4WzwEXCNALq0jz8nHWZ1oYTEsdrvSYVYI1WkTI=";
     };
 
+    postPatch = ''
+      substituteInPlace src/SConscript \
+        --replace-fail sdl2-config "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"
+    '';
+
     nativeBuildInputs = [
       pkg-config
       scons
@@ -54,16 +59,19 @@ let
     ];
 
     buildPhase = ''
-      sed -i -e s,/usr/local,$out, SConstruct
-      export CXXFLAGS="$(pkg-config --cflags SDL2_image)"
+      runHook preBuild
+      substituteInPlace SConstruct \
+        --replace-fail /usr/local "$out" \
+        --replace-fail pkg-config "${stdenv.cc.targetPrefix}pkg-config"
+      export CXXFLAGS="$(${stdenv.cc.targetPrefix}pkg-config --cflags SDL2_image)"
       scons -j$NIX_BUILD_CORES
+      runHook postBuild
     '';
-    installPhase = "scons install";
 
     meta = {
       description = "Car racing game";
       mainProgram = "vdrift";
-      homepage = "http://vdrift.net/";
+      homepage = "https://vdrift.net/";
       license = lib.licenses.gpl2Plus;
       maintainers = [ ];
       platforms = lib.platforms.linux;
