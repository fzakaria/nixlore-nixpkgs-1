From: "Alexandros Liarokapis" <liarokapis.v@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] juce: enable extras
Date: Wed, 14 Feb 2024 23:02:43 +0000
Message-ID: <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
In-Reply-To: <288898@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898/commits/41dd3cca21e1ea7da3b728f587fccd964f42977e
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds support for the various extra Juce utilities that
are hidden behind the `JUCE_BUILD_EXTRAS` cmake configuration flag.
There are no installation targets for these so we manually install them.
---
 pkgs/by-name/ju/juce/package.nix       | 123 +++++++++++++++++++++++++
 pkgs/development/misc/juce/default.nix |  70 --------------
 pkgs/top-level/all-packages.nix        |   2 +-
 3 files changed, 124 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/ju/juce/package.nix
 delete mode 100644 pkgs/development/misc/juce/default.nix

diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
new file mode 100644
index 000000000000..63319d578a92
--- /dev/null
+++ b/pkgs/by-name/ju/juce/package.nix
@@ -0,0 +1,123 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeDesktopItem
+, copyDesktopItems
+
+  # Native build inputs
+, cmake
+, pkg-config
+, makeWrapper
+
+  # Dependencies
+, alsa-lib
+, freetype
+, curl
+, libglvnd
+, webkitgtk
+, pcre
+, darwin
+, ladspaH
+
+  # Options
+, buildExtras ? true
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "juce";
+  version = "7.0.10";
+
+  src = fetchFromGitHub {
+    owner = "juce-framework";
+    repo = "juce";
+    rev = finalAttrs.version;
+    hash = "sha256-CAHhHPTUvIyDOh2CdvNmw26HfoWWtbqRRiR+3Ky4GYA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ] ++ lib.optionals buildExtras [
+    copyDesktopItems
+  ];
+
+  cmakeFlags = lib.optionals buildExtras [
+    "-DJUCE_BUILD_EXTRAS=ON"
+  ];
+
+  buildInputs = [
+    freetype # libfreetype.so
+    curl # libcurl.so
+    stdenv.cc.cc.lib # libstdc++.so libgcc_s.so
+    pcre # libpcre2.pc
+  ] ++ lib.optionals buildExtras [
+    ladspaH
+  ] ++ lib.optionals stdenv.isLinux [
+    alsa-lib # libasound.so
+    libglvnd # libGL.so
+    webkitgtk # webkit2gtk-4.0
+  ] ++ lib.optionals stdenv.isDarwin
+    (with darwin.apple_sdk.frameworks; [
+      Cocoa
+      MetalKit
+      WebKit
+    ] ++ lib.optionals buildExtras [
+      DiscRecording
+      CoreAudioKit
+      Accelerate
+      StoreKit
+    ]);
+
+  postPatch = lib.optionalString (stdenv.isDarwin && buildExtras) ''
+    substituteInPlace extras/Build/CMake/JUCEHelperTargets.cmake --replace "-flto" ""
+  '';
+
+  desktopItems = lib.optionals buildExtras [
+    (makeDesktopItem
+      {
+        name = "Projucer";
+        desktopName = "Projucer";
+        genericName = "JUCE project management tool";
+        comment = "IDE for working with JUCE based projects";
+        exec = "Projucer %f";
+        icon = "juce.png";
+        categories = [ "Development" ];
+        mimeTypes = [ "application/x-juce" ];
+        keywords = [ "Development" "IDE" "C++" ];
+      })
+  ];
+
+  postInstall = lib.optionalString buildExtras (
+    let
+      appCheck = isApp: isApp && stdenv.isDarwin;
+      appSuffix = isApp: if appCheck isApp then ".app" else "";
+      outDir = isApp: if appCheck isApp then "$out/Applications" else "$out/bin";
+      artefactPath = name: isApp: "extras/${name}/${name}_artefacts/Release/${name}${appSuffix isApp}";
+      mvArtefact = name: isApp: "mv ${artefactPath name isApp} ${outDir isApp}";
+    in
+    ''
+      ${lib.optionalString stdenv.isDarwin "mkdir $out/Applications"}
+
+      ${mvArtefact "Projucer" true}
+      ${mvArtefact "NetworkGraphicsDemo" true}
+      ${mvArtefact "AudioPluginHost" true}
+      ${mvArtefact "AudioPerformanceTest" true}
+      ${mvArtefact "UnitTestRunner" false}
+      ${mvArtefact "BinaryBuilder" false}
+
+      mkdir -p $out/share/pixmaps
+      cp $src/extras/Projucer/Source/BinaryData/Icons/juce_icon.png $out/share/pixmaps/juce.png
+    ''
+  );
+
+  meta = with lib; {
+    description = "Cross-platform C++ application framework";
+    longDescription = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
+    homepage = "https://github.com/juce-framework/JUCE";
+    license = with licenses; [ isc gpl3Plus ];
+    mainProgram = "juceaide";
+    maintainers = with maintainers; [ liarokapisv kashw2 ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
deleted file mode 100644
index 0899a948019e..000000000000
--- a/pkgs/development/misc/juce/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-
-# Native build inputs
-, cmake
-, pkg-config
-, makeWrapper
-
-# Dependencies
-, alsa-lib
-, freetype
-, curl
-, libglvnd
-, webkitgtk
-, pcre
-, darwin
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "juce";
-  version = "7.0.11";
-
-  src = fetchFromGitHub {
-    owner = "juce-framework";
-    repo = "juce";
-    rev = finalAttrs.version;
-    hash = "sha256-XFC+MYxUE3NatM2oYykiPJtiQLy33JD64VZFfZS2Tas=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "juce-6.1.2-cmake_install.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/juce/-/raw/4e6d34034b102af3cd762a983cff5dfc09e44e91/juce-6.1.2-cmake_install.patch";
-      hash = "sha256-fr2K/dH0Zam5QKS63zos7eq9QLwdr+bvQL5ZxScagVU=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    freetype # libfreetype.so
-    curl # libcurl.so
-    stdenv.cc.cc.lib # libstdc++.so libgcc_s.so
-    pcre # libpcre2.pc
-  ] ++ lib.optionals stdenv.isLinux [
-    alsa-lib # libasound.so
-    libglvnd # libGL.so
-    webkitgtk # webkit2gtk-4.0
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Cocoa
-    darwin.apple_sdk.frameworks.MetalKit
-    darwin.apple_sdk.frameworks.WebKit
-  ];
-
-  meta = with lib; {
-    description = "Cross-platform C++ application framework";
-    mainProgram = "juceaide";
-    longDescription = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
-    homepage = "https://github.com/juce-framework/JUCE";
-    license = with licenses; [ isc gpl3Plus ];
-    maintainers = with maintainers; [ kashw2 ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e4c7428dd5c..d2827f7dd837 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5579,7 +5579,7 @@ with pkgs;
 
   joystickwake = callPackage ../tools/games/joystickwake { };
 
-  juce = callPackage ../development/misc/juce {
+  juce = callPackage ../by-name/ju/juce/package.nix {
     stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
   };
 
