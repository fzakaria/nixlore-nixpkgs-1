From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildmidi: fix darwin build, use finalAttrs, remove patch
Date: Sun, 12 May 2024 18:04:28 +0000
Message-ID: <311126.patch.61ce10c9e243@nixpkgs.nixlore.dev>
In-Reply-To: <311126@nixpkgs.nixlore.dev>
References: <311126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311126/commits/61ce10c9e24334fbfb40b23b21eb4b4a3c4992df
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/wildmidi/default.nix            | 28 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 +--
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/wildmidi/default.nix b/pkgs/development/libraries/wildmidi/default.nix
index 19a8ae3d3957..922c7318b917 100644
--- a/pkgs/development/libraries/wildmidi/default.nix
+++ b/pkgs/development/libraries/wildmidi/default.nix
@@ -1,34 +1,34 @@
-{ lib, stdenv, fetchFromGitHub, writeTextFile, cmake, alsa-lib, OpenAL, CoreAudioKit, freepats }:
+{ lib, stdenv, fetchFromGitHub, writeTextFile, cmake, alsa-lib, darwin, freepats }:
 
 let
   defaultCfgPath = "${placeholder "out"}/etc/wildmidi/wildmidi.cfg";
+
+  inherit (darwin.apple_sdk.frameworks) OpenAL CoreAudio AudioUnit AudioToolbox CoreServices;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wildmidi";
   version = "0.4.6";
 
   src = fetchFromGitHub {
     owner = "Mindwerks";
     repo = "wildmidi";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-syjs8y75M2ul7whiZxnWMSskRJd0ixFqnep7qsTbiDE=";
+    rev = "wildmidi-${finalAttrs.version}";
+    hash = "sha256-syjs8y75M2ul7whiZxnWMSskRJd0ixFqnep7qsTbiDE=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = lib.optionals stdenv.buildPlatform.isLinux [
-    alsa-lib stdenv.cc.libc/*couldn't find libm*/
+    alsa-lib
+    stdenv.cc.libc # couldn't find libm
   ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
-    OpenAL CoreAudioKit
+    OpenAL
+    CoreAudio
+    AudioUnit
+    AudioToolbox
+    CoreServices
   ];
 
-  preConfigure = ''
-    # https://github.com/Mindwerks/wildmidi/issues/236
-    substituteInPlace src/wildmidi.pc.in \
-      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-      --replace '$'{exec_prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
-  '';
-
   cmakeFlags = [
     "-DWILDMIDI_CFG=${defaultCfgPath}"
   ];
@@ -59,4 +59,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b406a5a718bf..d44aae108336 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24931,9 +24931,7 @@ with pkgs;
 
   whereami = callPackage ../development/libraries/whereami { };
 
-  wildmidi = callPackage ../development/libraries/wildmidi {
-    inherit (darwin.apple_sdk.frameworks) OpenAL CoreAudioKit;
-  };
+  wildmidi = callPackage ../development/libraries/wildmidi { };
 
   wiredtiger = callPackage ../development/libraries/wiredtiger { };
 
