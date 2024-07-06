From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mbrola: uncombine
Date: Sat, 06 Jul 2024 21:45:32 +0000
Message-ID: <325124.patch.a8682a048c55@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124/commits/a8682a048c55a993260a93c5dac6ca42132f423d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for packages to depend on `mbrola` while keeping the dependency on `mbrola-voices` implicit, since it is huge. It will be eventually picked from the environment.

The old `mbrola` package is exposed as `mbrola.combined`.

Our `speechd` patch is only using the voices.
---
 pkgs/applications/audio/espeak-ng/default.nix |  2 +-
 pkgs/by-name/mb/mbrola/package.nix            | 81 +++++++++----------
 .../development/libraries/speechd/default.nix |  5 +-
 3 files changed, 42 insertions(+), 46 deletions(-)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index f0aebf4e4a32..46d13ff6910e 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     # Hardcode correct mbrola paths.
     (substituteAll {
       src = ./mbrola.patch;
-      inherit mbrola;
+      mbrola = mbrola.combined;
     })
   ];
 
diff --git a/pkgs/by-name/mb/mbrola/package.nix b/pkgs/by-name/mb/mbrola/package.nix
index 18f1bb336993..8a3062ecd455 100644
--- a/pkgs/by-name/mb/mbrola/package.nix
+++ b/pkgs/by-name/mb/mbrola/package.nix
@@ -1,52 +1,47 @@
-{ stdenv, lib, fetchFromGitHub, runCommandLocal, mbrola-voices }:
-
-let
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mbrola-voices,
+  runCommandLocal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "mbrola";
   version = "3.3";
 
-  meta = with lib; {
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ davidak ];
-    platforms = platforms.all;
-    description = "Speech synthesizer based on the concatenation of diphones";
-    homepage = "https://github.com/numediart/MBROLA";
+  src = fetchFromGitHub {
+    owner = "numediart";
+    repo = "MBROLA";
+    rev = finalAttrs.version;
+    hash = "sha256-/iOKBnQM17RwFNt/CBZ6gPduNvqJ2DAOyIsJ/c1+BvE=";
   };
 
-  bin = stdenv.mkDerivation {
-    pname = "${pname}-bin";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "numediart";
-      repo = "MBROLA";
-      rev = version;
-      sha256 = "1w86gv6zs2cbr0731n49z8v6xxw0g8b0hzyv2iqb9mqcfh38l8zy";
-    };
-
+  makeFlags = [
     # required for cross compilation
-    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-    installPhase = ''
-      runHook preInstall
-      install -D Bin/mbrola $out/bin/mbrola
-      rm -rf $out/share/mbrola/voices/*
-      runHook postInstall
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D Bin/mbrola $out/bin/mbrola
+    runHook postInstall
+  '';
+
+  passthru = {
+    combined = runCommandLocal "mbrola-combined-${finalAttrs.version}" { inherit (finalAttrs) meta; } ''
+      mkdir -p "$out/"
+      ln -s '${mbrola-voices}/share' "$out/"
+      ln -s '${finalAttrs.finalPackage}/bin' "$out/"
     '';
-
-    meta = meta // {
-      description = "Speech synthesizer based on the concatenation of diphones (binary only)";
-    };
   };
 
-in
-  runCommandLocal
-    "${pname}-${version}"
-    {
-      inherit pname version meta;
-    }
-    ''
-      mkdir -p "$out/share/mbrola"
-      ln -s '${mbrola-voices}/share' "$out/share"
-      ln -s '${bin}/bin' "$out/"
-    ''
-
+  meta = with lib; {
+    description = "Speech synthesizer based on the concatenation of diphones";
+    homepage = "https://github.com/numediart/MBROLA";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ davidak ];
+    mainProgram = "mbrola";
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
index 9b44c8e46d0c..8ad34c525b3e 100644
--- a/pkgs/development/libraries/speechd/default.nix
+++ b/pkgs/development/libraries/speechd/default.nix
@@ -19,7 +19,7 @@
 , withOss ? false
 , withFlite ? true, flite
 , withEspeak ? true, espeak, sonic, pcaudiolib
-, mbrola
+, mbrola-voices
 , withPico ? true, svox
 }:
 
@@ -43,7 +43,8 @@ in stdenv.mkDerivation rec {
     # Replace FHS paths.
     (substituteAll {
       src = ./fix-mbrola-paths.patch;
-      inherit espeak mbrola;
+      inherit espeak;
+      mbrola = mbrola-voices;
     })
   ];
 
