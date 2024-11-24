From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpxlab: migrate to by-name
Date: Sun, 24 Nov 2024 11:44:56 +0000
Message-ID: <358684.patch.bd4e8d2878d6@nixpkgs.nixlore.dev>
In-Reply-To: <358684@nixpkgs.nixlore.dev>
References: <358684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358684/commits/bd4e8d2878d69676cecfc7b04fb9b651d5abde5d
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpxlab/default.nix | 42 -------------------
 pkgs/by-name/gp/gpxlab/package.nix        | 49 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 49 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/misc/gpxlab/default.nix
 create mode 100644 pkgs/by-name/gp/gpxlab/package.nix

diff --git a/pkgs/applications/misc/gpxlab/default.nix b/pkgs/applications/misc/gpxlab/default.nix
deleted file mode 100644
index 4f1e3abde2f9..000000000000
--- a/pkgs/applications/misc/gpxlab/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ stdenv, mkDerivation, lib, fetchFromGitHub
-, qmake, qttools
-}:
-
-mkDerivation rec {
-  pname = "gpxlab";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "BourgeoisLab";
-    repo = "GPXLab";
-    rev = "v${version}";
-    sha256 = "080vnwcciqblfrbfyz9gjhl2lqw1hkdpbgr5qfrlyglkd4ynjd84";
-  };
-
-  nativeBuildInputs = [ qmake qttools ];
-
-  preConfigure = ''
-    lrelease GPXLab/locale/*.ts
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv GPXLab/GPXLab.app $out/Applications
-
-    mkdir -p $out/bin
-    ln -s $out/Applications/GPXLab.app/Contents/MacOS/GPXLab $out/bin/gpxlab
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/BourgeoisLab/GPXLab";
-    description = "Program to show and manipulate GPS tracks";
-    mainProgram = "gpxlab";
-    longDescription = ''
-      GPXLab is an application to display and manage GPS tracks
-      previously recorded with a GPS tracker.
-    '';
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/gp/gpxlab/package.nix b/pkgs/by-name/gp/gpxlab/package.nix
new file mode 100644
index 000000000000..07d09dd0edad
--- /dev/null
+++ b/pkgs/by-name/gp/gpxlab/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gpxlab";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "BourgeoisLab";
+    repo = "GPXLab";
+    rev = "v${version}";
+    sha256 = "080vnwcciqblfrbfyz9gjhl2lqw1hkdpbgr5qfrlyglkd4ynjd84";
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  preConfigure = ''
+    lrelease GPXLab/locale/*.ts
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv GPXLab/GPXLab.app $out/Applications
+
+    mkdir -p $out/bin
+    ln -s $out/Applications/GPXLab.app/Contents/MacOS/GPXLab $out/bin/gpxlab
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/BourgeoisLab/GPXLab";
+    description = "Program to show and manipulate GPS tracks";
+    mainProgram = "gpxlab";
+    longDescription = ''
+      GPXLab is an application to display and manage GPS tracks
+      previously recorded with a GPS tracker.
+    '';
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98a076259d50..4e3d28d5916d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14294,8 +14294,6 @@ with pkgs;
 
   gpu-screen-recorder-gtk = callPackage ../applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix { };
 
-  gpxlab = libsForQt5.callPackage ../applications/misc/gpxlab { };
-
   gpxsee-qt5 = libsForQt5.callPackage ../applications/misc/gpxsee { };
 
   gpxsee-qt6 = qt6Packages.callPackage ../applications/misc/gpxsee { };
