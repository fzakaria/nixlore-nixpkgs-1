From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dexed: unstable-2022-07-09 -> 0.9.8
Date: Fri, 22 Nov 2024 15:10:27 +0000
Message-ID: <358164.patch.3f8bf41b9378@nixpkgs.nixlore.dev>
In-Reply-To: <358164@nixpkgs.nixlore.dev>
References: <358164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358164/commits/3f8bf41b9378129f1cc9a6c2ac5edb08ffeadfc9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/dexed/default.nix | 38 +++++++++++------------
 pkgs/top-level/all-packages.nix           |  5 +--
 2 files changed, 20 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/audio/dexed/default.nix b/pkgs/applications/audio/dexed/default.nix
index 46cdb937f75e..81ee3e11e60e 100644
--- a/pkgs/applications/audio/dexed/default.nix
+++ b/pkgs/applications/audio/dexed/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, gitUpdater
 , cmake
 , pkg-config
 , libX11
@@ -11,32 +12,35 @@
 , freetype
 , alsa-lib
 , libjack2
-, Accelerate
-, Cocoa
-, WebKit
-, MetalKit
-, simd
-, DiscRecording
-, CoreAudioKit
+, apple-sdk_11
 }:
 
 stdenv.mkDerivation rec {
   pname = "dexed";
-  version = "unstable-2022-07-09";
+  version = "0.9.8";
 
   src = fetchFromGitHub {
     owner = "asb2m10";
     repo = "dexed";
-    rev = "2c036316bcd512818aa9cc8129767ad9e0ec7132";
+    rev = "refs/tags/v${version}";
     fetchSubmodules = true;
-    hash = "sha256-6buvA72YRlGjHWLPEZMr45lYYG6ZY+IWmylcHruX27g=";
+    hash = "sha256-mXr1KGzA+DF2dEgAJE4lpnefPqO8pqfnKa43vyjSJgU=";
   };
 
   postPatch = ''
-    # needs special setup on Linux, dunno if it can work on Darwin
-    sed -i -e '/juce::juce_recommended_lto_flags/d' Source/CMakeLists.txt
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64" CACHE INTERNAL "")' '# Not forcing output archs'
+
+    substituteInPlace Source/CMakeLists.txt \
+      --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # LTO needs special setup on Linux
+    substituteInPlace Source/CMakeLists.txt \
+      --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -52,13 +56,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libjack2
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Accelerate
-    Cocoa
-    WebKit
-    MetalKit
-    simd
-    DiscRecording
-    CoreAudioKit
+    apple-sdk_11
   ];
 
   # JUCE insists on only dlopen'ing these
@@ -97,6 +95,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = with lib; {
     description = "DX7 FM multi platform/multi format plugin";
     mainProgram = "Dexed";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4bd8afa3cfd..61b8c8c61e62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13739,10 +13739,7 @@ with pkgs;
 
   droopy = python3Packages.callPackage ../applications/networking/droopy { };
 
-  dexed = darwin.apple_sdk_11_0.callPackage ../applications/audio/dexed {
-    inherit (darwin.apple_sdk_11_0.frameworks) Accelerate Cocoa WebKit MetalKit DiscRecording CoreAudioKit;
-    inherit (darwin.apple_sdk_11_0.libs) simd;
-  };
+  dexed = callPackage ../applications/audio/dexed { };
 
   dwl = callPackage ../by-name/dw/dwl/package.nix {
     wlroots = wlroots_0_18;
