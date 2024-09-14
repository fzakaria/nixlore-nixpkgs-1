From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vapoursynth-mvtools: move to by-name and reformat
Date: Sat, 14 Sep 2024 10:22:55 +0000
Message-ID: <341794.patch.77e8114f7229@nixpkgs.nixlore.dev>
In-Reply-To: <341794@nixpkgs.nixlore.dev>
References: <341794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341794/commits/77e8114f7229e120ef3b13fa936270469295e25c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-mvtools/package.nix        | 41 +++++++++++++++++++
 .../libraries/vapoursynth-mvtools/default.nix | 29 -------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/va/vapoursynth-mvtools/package.nix
 delete mode 100644 pkgs/development/libraries/vapoursynth-mvtools/default.nix

diff --git a/pkgs/by-name/va/vapoursynth-mvtools/package.nix b/pkgs/by-name/va/vapoursynth-mvtools/package.nix
new file mode 100644
index 000000000000..41ae1a11ccee
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-mvtools/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  vapoursynth,
+  nasm,
+  fftwFloat,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vapoursynth-mvtools";
+  version = "24";
+
+  src = fetchFromGitHub {
+    owner = "dubhater";
+    repo = "vapoursynth-mvtools";
+    rev = "v${version}";
+    hash = "sha256-bEifU1PPNOBr6o9D6DGIzTaG4xjygBxkQYnZxd/4SwQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+  buildInputs = [
+    nasm
+    vapoursynth
+    fftwFloat
+  ];
+
+  configureFlags = [ "--libdir=$(out)/lib/vapoursynth" ];
+
+  meta = with lib; {
+    description = "Set of filters for motion estimation and compensation";
+    homepage = "https://github.com/dubhater/vapoursynth-mvtools";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ rnhmjoj ];
+  };
+}
diff --git a/pkgs/development/libraries/vapoursynth-mvtools/default.nix b/pkgs/development/libraries/vapoursynth-mvtools/default.nix
deleted file mode 100644
index cafac41abb1e..000000000000
--- a/pkgs/development/libraries/vapoursynth-mvtools/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook,
-  vapoursynth, nasm, fftwFloat
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vapoursynth-mvtools";
-  version = "24";
-
-  src = fetchFromGitHub {
-    owner  = "dubhater";
-    repo   = "vapoursynth-mvtools";
-    rev    = "v${version}";
-    hash   = "sha256-bEifU1PPNOBr6o9D6DGIzTaG4xjygBxkQYnZxd/4SwQ=";
-  };
-
-  nativeBuildInputs = [ pkg-config autoreconfHook ];
-  buildInputs = [
-    nasm vapoursynth fftwFloat
-  ];
-
-  configureFlags = [ "--libdir=$(out)/lib/vapoursynth" ];
-
-  meta = with lib; {
-    description = "Set of filters for motion estimation and compensation";
-    homepage = "https://github.com/dubhater/vapoursynth-mvtools";
-    license  = licenses.gpl2;
-    maintainers = with maintainers; [ rnhmjoj ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdb9a12185f0..58e056369fe4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19842,8 +19842,6 @@ with pkgs;
 
   vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
 
-  vapoursynth-mvtools = callPackage ../development/libraries/vapoursynth-mvtools { };
-
   vmmlib = callPackage ../development/libraries/vmmlib {
     inherit (darwin.apple_sdk.frameworks) Accelerate CoreGraphics CoreVideo;
   };
