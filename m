From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-sdl: mark broken on darwin
Date: Tue, 05 Nov 2024 14:18:50 +0000
Message-ID: <353837.patch.519cea4260a1@nixpkgs.nixlore.dev>
In-Reply-To: <353837@nixpkgs.nixlore.dev>
References: <353837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353837/commits/519cea4260a1f616181adf58d3fca00e26856575
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and disable sdltest on darwin, since it makes hydra builders run into
timeouts.
---
 pkgs/by-name/gu/guile-sdl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gu/guile-sdl/package.nix b/pkgs/by-name/gu/guile-sdl/package.nix
index 83879b26f7db..b996e6d84b47 100644
--- a/pkgs/by-name/gu/guile-sdl/package.nix
+++ b/pkgs/by-name/gu/guile-sdl/package.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  configureFlags = [
+    (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "sdltest")
+  ];
+
   buildInputs = [
     (lib.getDev SDL)
     (lib.getDev SDL_image)
@@ -50,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   meta = {
+    # clang-16: error: unsupported option '--visibility=hidden'; did you mean '-fvisibility=hidden'
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://www.gnu.org/software/guile-sdl/";
     description = "Guile bindings for SDL";
     license = lib.licenses.gpl3Plus;
