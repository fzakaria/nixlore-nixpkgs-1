From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raylib: add diniamo as a maintainer
Date: Thu, 21 Nov 2024 01:00:49 +0000
Message-ID: <357729.patch.33dc8b231430@nixpkgs.nixlore.dev>
In-Reply-To: <357729@nixpkgs.nixlore.dev>
References: <357729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357729/commits/33dc8b231430d7555d2b8a4dd087d6085e45680e
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raylib/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index 2b7bb3ee68f4..51c40b5101df 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -9,6 +9,8 @@
   alsa-lib,
   libpulseaudio,
   raylib-games,
+  libGLU,
+  libX11,
   platform ? "Desktop", # Note that "Web", "Android" and "Raspberry Pi" do not currently work
   pulseSupport ? stdenv.hostPlatform.isLinux,
   alsaSupport ? false,
@@ -48,8 +50,11 @@ lib.checkListOfEnum "${pname}: platform"
       nativeBuildInputs = [
         cmake
       ] ++ optional (builtins.length finalAttrs.appendRunpaths > 0) autoPatchelfHook;
+
       buildInputs = optional (platform == "Desktop") glfw ++ optional (platform == "SDL") SDL2;
 
+      propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libGLU libX11 ];
+
       # https://github.com/raysan5/raylib/wiki/CMake-Build-Options
       cmakeFlags =
         [
@@ -72,7 +77,7 @@ lib.checkListOfEnum "${pname}: platform"
         description = "Simple and easy-to-use library to enjoy videogames programming";
         homepage = "https://www.raylib.com/";
         license = lib.licenses.zlib;
-        maintainers = [ ];
+        maintainers = [ lib.maintainers.diniamo ];
         platforms = lib.platforms.all;
         changelog = "https://github.com/raysan5/raylib/blob/${finalAttrs.version}/CHANGELOG";
       };
