From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python313Packages.pydub: fix build, use replaceVars
Date: Mon, 27 Jan 2025 09:04:02 +0000
Message-ID: <377253.patch.a0abd7f410c5@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/a0abd7f410c541fde2fcc4ca0896f79bd91c913b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydub/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
index 868173a6c4bd..38d659e8149d 100644
--- a/pkgs/development/python-modules/pydub/default.nix
+++ b/pkgs/development/python-modules/pydub/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  audioop-lts,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -7,7 +8,7 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  substituteAll,
+  replaceVars,
 }:
 
 buildPythonPackage rec {
@@ -32,8 +33,7 @@ buildPythonPackage rec {
       hash = "sha256-3OIzvTgGK3r4/s5y7izHvouB4uJEmjO6cgKvegtTf7A=";
     })
     # Fix paths to ffmpeg, ffplay and ffprobe
-    (substituteAll {
-      src = ./ffmpeg-fix-path.patch;
+    (replaceVars ./ffmpeg-fix-path.patch {
       ffmpeg = lib.getExe ffmpeg-full;
       ffplay = lib.getExe' ffmpeg-full "ffplay";
       ffprobe = lib.getExe' ffmpeg-full "ffprobe";
@@ -42,6 +42,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
+  dependencies = [ audioop-lts ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
