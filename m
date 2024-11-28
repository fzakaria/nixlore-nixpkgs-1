From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fire: Move to pkgs/by-name
Date: Thu, 28 Nov 2024 11:07:53 +0000
Message-ID: <359816.patch.87cb5bd71201@nixpkgs.nixlore.dev>
In-Reply-To: <359816@nixpkgs.nixlore.dev>
References: <359816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359816/commits/87cb5bd712012ccc8eff7a4fc28b8ddc506fe669
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 652d9def63a53e4e195ae1825bee5afa1f3706a5)
---
 pkgs/applications/audio/fire/default.nix | 129 -----------------------
 pkgs/by-name/fi/fire/package.nix         | 129 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 129 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/applications/audio/fire/default.nix
 create mode 100644 pkgs/by-name/fi/fire/package.nix

diff --git a/pkgs/applications/audio/fire/default.nix b/pkgs/applications/audio/fire/default.nix
deleted file mode 100644
index f8f32d05708f..000000000000
--- a/pkgs/applications/audio/fire/default.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  catch2_3,
-  cmake,
-  pkg-config,
-  libX11,
-  libXrandr,
-  libXinerama,
-  libXext,
-  libXcursor,
-  freetype,
-  alsa-lib,
-  apple-sdk_11,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fire";
-  version = "1.0.1-unstable-2024-10-22";
-
-  src = fetchFromGitHub {
-    owner = "jerryuhoo";
-    repo = "Fire";
-    rev = "4c3275caa0dbd9e65c6c3d574cc5ac1c828e529a";
-    fetchSubmodules = true;
-    hash = "sha256-DyYP/uDawa+m2FtNvEvu36iRl6zfMyGNMMad5f/rX4k=";
-  };
-
-  postPatch =
-    ''
-      # Disable automatic copying of built plugins during buildPhase, it defaults
-      # into user home and we want to have building & installing separated.
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      # Remove hardcoded LTO flags: needs extra setup on Linux
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
-    ''
-    + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'include(Tests)' '# Not building tests' \
-        --replace-fail 'include(Benchmarks)' '# Not building benchmark test'
-    '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      libX11
-      libXrandr
-      libXinerama
-      libXext
-      libXcursor
-      freetype
-      alsa-lib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CATCH2" "${catch2_3.src}")
-  ];
-
-  installPhase =
-    let
-      pathMappings =
-        [
-          {
-            from = "LV2";
-            to = "${placeholder "out"}/${
-              if stdenv.hostPlatform.isDarwin then "Library/Audio/Plug-Ins/LV2" else "lib/lv2"
-            }";
-          }
-          {
-            from = "VST3";
-            to = "${placeholder "out"}/${
-              if stdenv.hostPlatform.isDarwin then "Library/Audio/Plug-Ins/VST3" else "lib/vst3"
-            }";
-          }
-          # this one's a guess, don't know where ppl have agreed to put them yet
-          {
-            from = "CLAP";
-            to = "${placeholder "out"}/${
-              if stdenv.hostPlatform.isDarwin then "Library/Audio/Plug-Ins/CLAP" else "lib/clap"
-            }";
-          }
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          {
-            from = "AU";
-            to = "${placeholder "out"}/Library/Audio/Plug-Ins/Components";
-          }
-        ];
-    in
-    ''
-      runHook preInstall
-
-    ''
-    + lib.strings.concatMapStringsSep "\n" (entry: ''
-      mkdir -p ${entry.to}
-      # Exact path of the build artefact depends on used CMAKE_BUILD_TYPE
-      cp -r Fire_artefacts/*/${entry.from}/* ${entry.to}/
-    '') pathMappings
-    + ''
-
-      runHook postInstall
-    '';
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
-
-  meta = {
-    description = "Multi-band distortion plugin by Wings";
-    homepage = "https://github.com/jerryuhoo/Fire";
-    license = lib.licenses.agpl3Only; # Not clarified if Only or Plus
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-  };
-})
diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
new file mode 100644
index 000000000000..f8f32d05708f
--- /dev/null
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -0,0 +1,129 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  catch2_3,
+  cmake,
+  pkg-config,
+  libX11,
+  libXrandr,
+  libXinerama,
+  libXext,
+  libXcursor,
+  freetype,
+  alsa-lib,
+  apple-sdk_11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fire";
+  version = "1.0.1-unstable-2024-10-22";
+
+  src = fetchFromGitHub {
+    owner = "jerryuhoo";
+    repo = "Fire";
+    rev = "4c3275caa0dbd9e65c6c3d574cc5ac1c828e529a";
+    fetchSubmodules = true;
+    hash = "sha256-DyYP/uDawa+m2FtNvEvu36iRl6zfMyGNMMad5f/rX4k=";
+  };
+
+  postPatch =
+    ''
+      # Disable automatic copying of built plugins during buildPhase, it defaults
+      # into user home and we want to have building & installing separated.
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'COPY_PLUGIN_AFTER_BUILD TRUE' 'COPY_PLUGIN_AFTER_BUILD FALSE'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Remove hardcoded LTO flags: needs extra setup on Linux
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
+    ''
+    + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'include(Tests)' '# Not building tests' \
+        --replace-fail 'include(Benchmarks)' '# Not building benchmark test'
+    '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      libX11
+      libXrandr
+      libXinerama
+      libXext
+      libXcursor
+      freetype
+      alsa-lib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CATCH2" "${catch2_3.src}")
+  ];
+
+  installPhase =
+    let
+      pathMappings =
+        [
+          {
+            from = "LV2";
+            to = "${placeholder "out"}/${
+              if stdenv.hostPlatform.isDarwin then "Library/Audio/Plug-Ins/LV2" else "lib/lv2"
+            }";
+          }
+          {
+            from = "VST3";
+            to = "${placeholder "out"}/${
+              if stdenv.hostPlatform.isDarwin then "Library/Audio/Plug-Ins/VST3" else "lib/vst3"
+            }";
+          }
+          # this one's a guess, don't know where ppl have agreed to put them yet
+          {
+            from = "CLAP";
+            to = "${placeholder "out"}/${
+              if stdenv.hostPlatform.isDarwin then "Library/Audio/Plug-Ins/CLAP" else "lib/clap"
+            }";
+          }
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          {
+            from = "AU";
+            to = "${placeholder "out"}/Library/Audio/Plug-Ins/Components";
+          }
+        ];
+    in
+    ''
+      runHook preInstall
+
+    ''
+    + lib.strings.concatMapStringsSep "\n" (entry: ''
+      mkdir -p ${entry.to}
+      # Exact path of the build artefact depends on used CMAKE_BUILD_TYPE
+      cp -r Fire_artefacts/*/${entry.from}/* ${entry.to}/
+    '') pathMappings
+    + ''
+
+      runHook postInstall
+    '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
+  meta = {
+    description = "Multi-band distortion plugin by Wings";
+    homepage = "https://github.com/jerryuhoo/Fire";
+    license = lib.licenses.agpl3Only; # Not clarified if Only or Plus
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96dcc3887a41..d9c38f903ac7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14081,8 +14081,6 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) CoreServices Security;
   };
 
-  fire = callPackage ../applications/audio/fire { };
-
   buildMozillaMach = opts: callPackage (import ../applications/networking/browsers/firefox/common.nix opts) { };
 
   firefox-unwrapped = import ../applications/networking/browsers/firefox/packages/firefox.nix {
