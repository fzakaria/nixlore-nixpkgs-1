From: "pca006132" <john.lck40@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.audiotools: 3.1.1 -> 3.1.1-unstable-2020-07-29
Date: Sun, 02 Mar 2025 16:23:46 +0000
Message-ID: <386416.patch.a96a14eafa73@nixpkgs.nixlore.dev>
In-Reply-To: <386416@nixpkgs.nixlore.dev>
References: <386416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386416/commits/a96a14eafa73918aa91d589c2bc8e65075a66fcc
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and enabled most of the optional features
---
 .../python-modules/audiotools/default.nix     | 53 +++++++++++++++----
 1 file changed, 44 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/audiotools/default.nix b/pkgs/development/python-modules/audiotools/default.nix
index b714062be313..ea89adb37e19 100644
--- a/pkgs/development/python-modules/audiotools/default.nix
+++ b/pkgs/development/python-modules/audiotools/default.nix
@@ -7,26 +7,61 @@
   AudioToolbox,
   AudioUnit,
   CoreServices,
+  pkg-config,
+  libmpg123,
+  lame,
+  twolame,
+  libopus,
+  opusfile,
+  libvorbis,
+  libcdio,
+  libcdio-paranoia,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "audiotools";
-  version = "3.1.1";
+  version = "3.1.1-unstable-2020-07-29";
   pyproject = true;
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    AudioToolbox
-    AudioUnit
-    CoreServices
+  nativeBuildInputs = [
+    pkg-config
   ];
 
+  buildInputs =
+    [
+      libmpg123 # MP2/MP3 decoding
+      lame # MP3 encoding
+      twolame # MP2 encoding
+      opusfile # opus decoding
+      libopus # opus encoding
+      libvorbis # ogg encoding/decoding
+      libcdio # CD reading
+      libcdio-paranoia # CD reading
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AudioToolbox
+      AudioUnit
+      CoreServices
+    ];
+
+  preConfigure = ''
+    # need to change probe to yes because mp3lame is not reported in pkg-config
+    substituteInPlace setup.cfg \
+      --replace-fail "mp3lame:           probe" "mp3lame:           yes"
+  '';
+
+  # the python code contains #variant formats, PY_SSIZE_T_CLEAN must be defined
+  # before including Python.h for 3.10 or newer
+  # the last released version does not contain the required fix for python 3.10
   src = fetchFromGitHub {
     owner = "tuffy";
     repo = "python-audio-tools";
-    rev = "v${version}";
-    hash = "sha256-y+EiK9BktyTWowOiJvOb2YjtbPa7R62Wb5zinkyt1OM=";
+    rev = "de55488dc982e3f6375cde2d0c2ea6aad1b1c31c";
+    hash = "sha256-iRakeV4Sg4oU0JtiA0O3jnmLJt99d89Hg6v9onUaSnw=";
   };
 
   meta = with lib; {
