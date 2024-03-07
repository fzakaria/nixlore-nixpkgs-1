From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] treewide: refactor to use darwin.installBinaryPackage (monitorcontrol)
Date: Thu, 07 Mar 2024 05:14:56 +0000
Message-ID: <293961.patch.8b89c2cbbd1d@nixpkgs.nixlore.dev>
In-Reply-To: <293961@nixpkgs.nixlore.dev>
References: <293961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293961/commits/8b89c2cbbd1de539370cfd02b08ef3d019ba7523
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/monitorcontrol/default.nix           | 34 -------------------
 .../darwin/monitorcontrol/default.nix         | 25 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 pkgs/top-level/darwin-packages.nix            |  2 ++
 4 files changed, 27 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/misc/monitorcontrol/default.nix
 create mode 100644 pkgs/os-specific/darwin/monitorcontrol/default.nix

diff --git a/pkgs/applications/misc/monitorcontrol/default.nix b/pkgs/applications/misc/monitorcontrol/default.nix
deleted file mode 100644
index b5a6935958e2..000000000000
--- a/pkgs/applications/misc/monitorcontrol/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, fetchurl, stdenv, _7zz }:
-
-# This cannot be built from source due to the problematic nature of XCode - so
-# this is what it's like when doves cry?
-
-stdenv.mkDerivation rec {
-  pname = "MonitorControl";
-  version = "4.2.0";
-
-  src = fetchurl {
-    url =
-      "https://github.com/MonitorControl/${pname}/releases/download/v${version}/MonitorControl.${version}.dmg";
-    sha256 = "Q96uK6wVe1D2uLvWL+pFR6LcmrU7cgmr2Y5tPvvTDgI=";
-  };
-
-  # MonitorControl.${version}.dmg is APFS formatted, unpack with 7zz
-  nativeBuildInputs = [ _7zz ];
-
-  sourceRoot = "MonitorControl.app";
-
-  installPhase = ''
-    mkdir -p "$out/Applications/MonitorControl.app"
-    cp -R . "$out/Applications/MonitorControl.app"
-  '';
-
-  meta = with lib; {
-    description = "A macOS system extension to control brightness and volume of external displays with native OSD";
-    longDescription = "Controls your external display brightness and volume and shows native OSD. Use menulet sliders or the keyboard, including native Apple keys!";
-    homepage = "https://github.com/MonitorControl/MonitorControl#readme";
-    license = licenses.mit;
-    maintainers = with maintainers; [ cbleslie cottand ];
-    platforms = platforms.darwin;
-  };
-}
diff --git a/pkgs/os-specific/darwin/monitorcontrol/default.nix b/pkgs/os-specific/darwin/monitorcontrol/default.nix
new file mode 100644
index 000000000000..09fc5e7538c1
--- /dev/null
+++ b/pkgs/os-specific/darwin/monitorcontrol/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchurl, darwin }:
+
+# This cannot be built from source due to the problematic nature of XCode - so
+# this is what it's like when doves cry?
+
+darwin.installBinaryPackage rec {
+  pname = "MonitorControl";
+  version = "4.2.0";
+
+  src = fetchurl {
+    url =
+      "https://github.com/MonitorControl/${pname}/releases/download/v${version}/MonitorControl.${version}.dmg";
+    sha256 = "Q96uK6wVe1D2uLvWL+pFR6LcmrU7cgmr2Y5tPvvTDgI=";
+  };
+
+  appName = "MonitorControl.app";
+
+  meta = with lib; {
+    description = "A macOS system extension to control brightness and volume of external displays with native OSD";
+    longDescription = "Controls your external display brightness and volume and shows native OSD. Use menulet sliders or the keyboard, including native Apple keys!";
+    homepage = "https://github.com/MonitorControl/MonitorControl#readme";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cbleslie cottand ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc92117f36b6..c366f020c1c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33367,8 +33367,6 @@ with pkgs;
 
   mod-distortion = callPackage ../applications/audio/mod-distortion { };
 
-  monitorcontrol = callPackage ../applications/misc/monitorcontrol { };
-
   xmr-stak = callPackage ../applications/misc/xmr-stak { };
 
   xmrig = darwin.apple_sdk_11_0.callPackage ../applications/misc/xmrig { };
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 090b2ba87636..26d904601fea 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -182,6 +182,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
     inherit (pkgs.darwin) cctools sigtool;
   };
 
+  monitorcontrol = callPackage ../os-specific/darwin/monitorcontrol { };
+
   opencflite = callPackage ../os-specific/darwin/opencflite { };
 
   openwith = pkgs.darwin.apple_sdk_11_0.callPackage ../os-specific/darwin/openwith {
