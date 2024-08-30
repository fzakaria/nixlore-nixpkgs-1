From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python312Packages.matplotlib: don't propagate numpy_1
Date: Fri, 30 Aug 2024 06:40:56 +0000
Message-ID: <338334.patch.0e9a56e5a766@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/0e9a56e5a76666ed8ddaf95ddfc2d6069b3e4e6a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 2bcf4d246c45..abb86a372f32 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -125,6 +125,9 @@ buildPythonPackage rec {
 
   buildInputs =
     [
+      # Intentionally not propagating it, so users will be able to use either
+      # numpy_1 or numpy_2
+      numpy
       ffmpeg-headless
       freetype
       qhull
@@ -159,7 +162,6 @@ buildPythonPackage rec {
       cycler
       fonttools
       kiwisolver
-      numpy
       packaging
       pillow
       pyparsing
