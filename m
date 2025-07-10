From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmetronome: Migrate to by-name
Date: Thu, 10 Jul 2025 16:23:21 +0000
Message-ID: <424093.patch.1f6463e29146@nixpkgs.nixlore.dev>
In-Reply-To: <424093@nixpkgs.nixlore.dev>
References: <424093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424093/commits/1f6463e2914688c7641be4790712c4a3208fc069
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/kmetronome/default.nix | 48 -------------------
 pkgs/by-name/km/kmetronome/package.nix        | 45 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/audio/kmetronome/default.nix
 create mode 100644 pkgs/by-name/km/kmetronome/package.nix

diff --git a/pkgs/applications/audio/kmetronome/default.nix b/pkgs/applications/audio/kmetronome/default.nix
deleted file mode 100644
index bcb5914bebf3..000000000000
--- a/pkgs/applications/audio/kmetronome/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pandoc,
-  pkg-config,
-  qttools,
-  alsa-lib,
-  drumstick,
-  qtbase,
-  qtsvg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kmetronome";
-  version = "1.4.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-FJVmSMu0KDoq8DHRxxGyHQQflPCvH1h+WdsV9wcPAPA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pandoc
-    pkg-config
-    qttools
-  ];
-
-  buildInputs = [
-    alsa-lib
-    drumstick
-    qtbase
-    qtsvg
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    homepage = "https://kmetronome.sourceforge.io/";
-    description = "ALSA MIDI metronome with Qt interface";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-    mainProgram = "kmetronome";
-  };
-}
diff --git a/pkgs/by-name/km/kmetronome/package.nix b/pkgs/by-name/km/kmetronome/package.nix
new file mode 100644
index 000000000000..bfd408cda384
--- /dev/null
+++ b/pkgs/by-name/km/kmetronome/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pandoc,
+  pkg-config,
+  alsa-lib,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kmetronome";
+  version = "1.4.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/kmetronome/${finalAttrs.version}/kmetronome-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-FJVmSMu0KDoq8DHRxxGyHQQflPCvH1h+WdsV9wcPAPA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pandoc
+    pkg-config
+    qt6Packages.qttools
+  ];
+
+  buildInputs = [
+    alsa-lib
+    qt6Packages.drumstick
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    homepage = "https://kmetronome.sourceforge.io/";
+    description = "ALSA MIDI metronome with Qt interface";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ orivej ];
+    platforms = lib.platforms.linux;
+    mainProgram = "kmetronome";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16a3b83a96c0..c9e41af05e8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12849,8 +12849,6 @@ with pkgs;
     llvmPackages = llvmPackages_13;
   };
 
-  kmetronome = qt6Packages.callPackage ../applications/audio/kmetronome { };
-
   kmplayer = libsForQt5.callPackage ../applications/video/kmplayer { };
 
   kmymoney = libsForQt5.callPackage ../applications/office/kmymoney { };
