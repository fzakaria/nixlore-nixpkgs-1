From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dillo: hardcode fltk to fully encapsulate package.nix
Date: Mon, 14 Apr 2025 00:01:17 +0000
Message-ID: <398470.patch.56fa3f71b917@nixpkgs.nixlore.dev>
In-Reply-To: <398470@nixpkgs.nixlore.dev>
References: <398470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398470/commits/56fa3f71b9178885b225f1fa588fd041da56abbe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bundle in rev -> tag with refactor
---
 pkgs/by-name/di/dillo/package.nix | 8 ++++----
 pkgs/top-level/all-packages.nix   | 4 ----
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/di/dillo/package.nix b/pkgs/by-name/di/dillo/package.nix
index cc6b32b1d205..59e1ea96d604 100644
--- a/pkgs/by-name/di/dillo/package.nix
+++ b/pkgs/by-name/di/dillo/package.nix
@@ -2,7 +2,7 @@
   lib,
   autoreconfHook,
   fetchFromGitHub,
-  fltk,
+  fltk13,
   giflib,
   libXcursor,
   libXi,
@@ -36,19 +36,19 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "dillo-browser";
     repo = "dillo";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-9nJq20iW8/UI3GgXWje+46WDSu3/omd1PN/uTlYCOac=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    fltk
+    fltk13
     which
   ];
 
   buildInputs = [
-    fltk
+    fltk13
     giflib
     libXcursor
     libXi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27b6c4de43e8..c636efc23577 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19527,10 +19527,6 @@ with pkgs;
 
   animdl = python3Packages.callPackage ../applications/video/animdl { };
 
-  dillo = callPackage ../by-name/di/dillo/package.nix {
-    fltk = fltk13;
-  };
-
   cantata = callPackage ../by-name/ca/cantata/package.nix {
     ffmpeg = ffmpeg_6;
   };
