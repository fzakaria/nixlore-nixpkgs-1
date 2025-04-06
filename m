From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tunefish: unstable-2020-08-13 -> 0-unstable-2021-12-19
Date: Sun, 06 Apr 2025 11:07:33 +0000
Message-ID: <396532.patch.a0f69133a688@nixpkgs.nixlore.dev>
In-Reply-To: <396532@nixpkgs.nixlore.dev>
References: <396532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396532/commits/a0f69133a68824dd10fc98ba47feecc7fcf74aba
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix build
- add vst and vst3 plugins
---
 pkgs/applications/audio/tunefish/default.nix | 19 ++++++++++++++-----
 pkgs/top-level/all-packages.nix              |  4 +---
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/tunefish/default.nix b/pkgs/applications/audio/tunefish/default.nix
index a953f5960122..55a675c2f16d 100644
--- a/pkgs/applications/audio/tunefish/default.nix
+++ b/pkgs/applications/audio/tunefish/default.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation {
   pname = "tunefish";
-  version = "unstable-2020-08-13";
+  version = "0-unstable-2021-12-19";
 
   src = fetchFromGitHub {
     owner = "jpcima";
     repo = "tunefish";
-    rev = "b3d83cc66201619f6399500f6897fbeb1786d9ed";
+    rev = "c801c6cab63bb9e78e38ed69bd92024f2c667f00";
+    hash = "sha256-ZH2VD0IydEFdbB3Ht5D6/lbcWLQHBuu9GyasVP7VefI=";
     fetchSubmodules = true;
-    sha256 = "0rjpq3s609fblzkvnc9729glcnfinmxljh0z8ldpzr245h367zxh";
   };
 
   nativeBuildInputs = [
@@ -54,8 +54,17 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
-    mkdir -p $out/lib/lv2
-    cp -r src/tunefish4/Builds/LinuxMakefile/build/Tunefish4.lv2 $out/lib/lv2
+    runHook preInstall
+
+    mkdir -p $out/lib/{lv2,vst,vst3/Tunefish4.vst3}
+
+    pushd src/tunefish4/Builds/LinuxMakefile/build
+    cp -r "Tunefish4.lv2" $out/lib/lv2
+    cp -r "Tunefish4.vst3/Contents/x86_64-linux"/* $out/lib/vst3/Tunefish4.vst3
+    cp "Tunefish4.so" $out/lib/vst
+    popd
+
+    runHook postInstall
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ab5698e8162..561dde944cb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16476,9 +16476,7 @@ with pkgs;
 
   trojita = libsForQt5.callPackage ../applications/networking/mailreaders/trojita { };
 
-  tunefish = callPackage ../applications/audio/tunefish {
-    stdenv = clangStdenv; # https://github.com/jpcima/tunefish/issues/4
-  };
+  tunefish = callPackage ../applications/audio/tunefish { };
 
   tuxclocker = libsForQt5.callPackage ../applications/misc/tuxclocker {
     tuxclocker-plugins = tuxclocker-plugins-with-unfree;
