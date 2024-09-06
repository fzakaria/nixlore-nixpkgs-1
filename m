From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] SDL2: use `apple-sdk`
Date: Fri, 06 Sep 2024 12:40:15 +0000
Message-ID: <340077.patch.aadb8e853e0c@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/aadb8e853e0c615e8e6568298aa9f7417ee9faa8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index ca683102e5cf..0133f7badada 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -2,7 +2,7 @@
   lib,
   alsa-lib,
   audiofile,
-  darwin,
+  apple-sdk,
   dbus,
   fetchFromGitHub,
   ibus,
@@ -62,14 +62,6 @@
 # NOTE: When editing this expression see if the same change applies to
 # SDL expression too
 let
-  inherit (darwin.apple_sdk.frameworks)
-    AudioUnit
-    Cocoa
-    CoreAudio
-    CoreServices
-    ForceFeedback
-    OpenGL
-    ;
   dlopenPropagatedBuildInputs =
     # Propagated for #include <GLES/gl.h> in SDL_opengles.h.
     lib.optionals (openglSupport && !stdenv.isDarwin) [ libGL ]
@@ -155,12 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals ibusSupport [ ibus ]
     ++ lib.optionals waylandSupport [ wayland-protocols ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      AudioUnit
-      Cocoa
-      CoreAudio
-      CoreServices
-      ForceFeedback
-      OpenGL
+      apple-sdk
     ];
 
   configureFlags = [
