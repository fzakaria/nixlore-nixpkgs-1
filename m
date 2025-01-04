From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snd: move to pkgs/by-name, refactor
Date: Sat, 04 Jan 2025 01:29:29 +0000
Message-ID: <370772.patch.39f6fbae2792@nixpkgs.nixlore.dev>
In-Reply-To: <370772@nixpkgs.nixlore.dev>
References: <370772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370772/commits/39f6fbae2792067521ee4fb4510fe27b386604a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/snd/default.nix | 34 ---------------
 pkgs/by-name/sn/snd/package.nix         | 56 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 --
 3 files changed, 56 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/audio/snd/default.nix
 create mode 100644 pkgs/by-name/sn/snd/package.nix

diff --git a/pkgs/applications/audio/snd/default.nix b/pkgs/applications/audio/snd/default.nix
deleted file mode 100644
index d239888d6d52..000000000000
--- a/pkgs/applications/audio/snd/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config
-, alsa-lib, fftw, gsl, motif, xorg
-, CoreServices, CoreMIDI
-}:
-
-stdenv.mkDerivation rec {
-  pname = "snd";
-  version = "25.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/snd/snd-${version}.tar.gz";
-    sha256 = "sha256-WJ5/XBqwV19ZoJufz2gMCMsmJfuKEPgwX/YveYp7j4s=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ fftw gsl motif ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices CoreMIDI ]
-    ++ (with xorg; [ libXext libXft libXpm libXt ]);
-
-  configureFlags = [ "--with-motif" ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Sound editor";
-    homepage = "https://ccrma.stanford.edu/software/snd/";
-    platforms = platforms.unix;
-    license = licenses.free;
-    maintainers = [ ];
-    mainProgram = "snd";
-  };
-}
diff --git a/pkgs/by-name/sn/snd/package.nix b/pkgs/by-name/sn/snd/package.nix
new file mode 100644
index 000000000000..3859ee06543d
--- /dev/null
+++ b/pkgs/by-name/sn/snd/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  alsa-lib,
+  fftw,
+  gsl,
+  motif,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "snd";
+  version = "25.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/snd/snd-${version}.tar.gz";
+    hash = "sha256-WJ5/XBqwV19ZoJufz2gMCMsmJfuKEPgwX/YveYp7j4s=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      fftw
+      gsl
+      motif
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
+    ++ (with xorg; [
+      libXext
+      libXft
+      libXpm
+      libXt
+    ]);
+
+  configureFlags = [
+    "--with-motif"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Sound editor";
+    homepage = "https://ccrma.stanford.edu/software/snd/";
+    platforms = platforms.unix;
+    license = licenses.free;
+    maintainers = [ ];
+    mainProgram = "snd";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ca554821197..311868db5ffe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15299,10 +15299,6 @@ with pkgs;
 
   smartdeblur = libsForQt5.callPackage ../applications/graphics/smartdeblur { };
 
-  snd = darwin.apple_sdk_11_0.callPackage ../applications/audio/snd {
-    inherit (darwin.apple_sdk_11_0.frameworks) CoreServices CoreMIDI;
-  };
-
   soci = callPackage ../development/libraries/soci { };
 
   socialscan = with python3.pkgs; toPythonApplication socialscan;
