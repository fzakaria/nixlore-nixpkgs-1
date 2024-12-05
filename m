From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] milkytracker: Migrate to by-name
Date: Thu, 05 Dec 2024 21:37:41 +0000
Message-ID: <362208.patch.56262ecfd3f8@nixpkgs.nixlore.dev>
In-Reply-To: <362208@nixpkgs.nixlore.dev>
References: <362208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362208/commits/56262ecfd3f87bf6b47d70c9ca871dbcfe8ae07b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/milkytracker/default.nix            | 70 -------------------
 pkgs/by-name/mi/milkytracker/package.nix      | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 70 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/audio/milkytracker/default.nix
 create mode 100644 pkgs/by-name/mi/milkytracker/package.nix

diff --git a/pkgs/applications/audio/milkytracker/default.nix b/pkgs/applications/audio/milkytracker/default.nix
deleted file mode 100644
index 526756b31b8c..000000000000
--- a/pkgs/applications/audio/milkytracker/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  alsa-lib,
-  cmake,
-  libjack2,
-  lhasa,
-  makeWrapper,
-  pkg-config,
-  rtmidi,
-  SDL2,
-  zlib,
-  zziplib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "milkytracker";
-  version = "1.05.01";
-
-  src = fetchFromGitHub {
-    owner = "milkytracker";
-    repo = "MilkyTracker";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-31Jy93bQj9wZ9vWJe5DVnBqFXfPSH1qmk8kcT/t+FY0=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      lhasa
-      libjack2
-      rtmidi
-      SDL2
-      zlib
-      zziplib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-    ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 $src/resources/milkytracker.desktop $out/share/applications/milkytracker.desktop
-    install -Dm644 $src/resources/pictures/carton.png $out/share/pixmaps/milkytracker.png
-    install -Dm644 $src/resources/org.milkytracker.MilkyTracker.metainfo.xml $out/share/appdata/org.milkytracker.MilkyTracker.metainfo.xml
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Music tracker application, similar to Fasttracker II";
-    homepage = "https://milkytracker.org/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    # ibtool -> real Xcode -> I can't get that, and Ofborg can't test that
-    broken = stdenv.hostPlatform.isDarwin;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    mainProgram = "milkytracker";
-  };
-})
diff --git a/pkgs/by-name/mi/milkytracker/package.nix b/pkgs/by-name/mi/milkytracker/package.nix
new file mode 100644
index 000000000000..526756b31b8c
--- /dev/null
+++ b/pkgs/by-name/mi/milkytracker/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  alsa-lib,
+  cmake,
+  libjack2,
+  lhasa,
+  makeWrapper,
+  pkg-config,
+  rtmidi,
+  SDL2,
+  zlib,
+  zziplib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "milkytracker";
+  version = "1.05.01";
+
+  src = fetchFromGitHub {
+    owner = "milkytracker";
+    repo = "MilkyTracker";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-31Jy93bQj9wZ9vWJe5DVnBqFXfPSH1qmk8kcT/t+FY0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      lhasa
+      libjack2
+      rtmidi
+      SDL2
+      zlib
+      zziplib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 $src/resources/milkytracker.desktop $out/share/applications/milkytracker.desktop
+    install -Dm644 $src/resources/pictures/carton.png $out/share/pixmaps/milkytracker.png
+    install -Dm644 $src/resources/org.milkytracker.MilkyTracker.metainfo.xml $out/share/appdata/org.milkytracker.MilkyTracker.metainfo.xml
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Music tracker application, similar to Fasttracker II";
+    homepage = "https://milkytracker.org/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    # ibtool -> real Xcode -> I can't get that, and Ofborg can't test that
+    broken = stdenv.hostPlatform.isDarwin;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    mainProgram = "milkytracker";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b8ef4e29fec..bf12e6681748 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13284,10 +13284,6 @@ with pkgs;
       stdenv;
   };
 
-  milkytracker = callPackage ../applications/audio/milkytracker {
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreAudio Foundation;
-  };
-
   ptcollab = callPackage ../by-name/pt/ptcollab/package.nix {
     stdenv = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   };
