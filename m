From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zegrapher: migrate to by-name
Date: Thu, 10 Oct 2024 01:37:32 +0000
Message-ID: <347631.patch.220618e6a940@nixpkgs.nixlore.dev>
In-Reply-To: <347631@nixpkgs.nixlore.dev>
References: <347631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347631/commits/220618e6a9403ec60db43346d1c9b8c8f6306020
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/zegrapher/default.nix        | 37 ------------------
 pkgs/by-name/ze/zegrapher/package.nix         | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/science/math/zegrapher/default.nix
 create mode 100644 pkgs/by-name/ze/zegrapher/package.nix

diff --git a/pkgs/applications/science/math/zegrapher/default.nix b/pkgs/applications/science/math/zegrapher/default.nix
deleted file mode 100644
index ffe337efd7db..000000000000
--- a/pkgs/applications/science/math/zegrapher/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, qmake
-, wrapQtAppsHook
-, boost }:
-
-stdenv.mkDerivation rec {
-  pname = "zegrapher";
-  version = "3.1.1";
-
-  src = fetchFromGitHub {
-    owner = "AdelKS";
-    repo = "ZeGrapher";
-    rev = "v${version}";
-    sha256 = "sha256-OSQXm0gDI1zM2MBM4iiY43dthJcAZJkprklolsNMEvk=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    boost
-  ];
-
-  meta = with lib; {
-    homepage = "https://zegrapher.com/";
-    description = "Open source math plotter";
-    mainProgram = "ZeGrapher";
-    longDescription = ''
-      An open source, free and easy to use math plotter. It can plot functions,
-      sequences, parametric equations and data on the plane.
-    '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/by-name/ze/zegrapher/package.nix b/pkgs/by-name/ze/zegrapher/package.nix
new file mode 100644
index 000000000000..88b3f0c8775e
--- /dev/null
+++ b/pkgs/by-name/ze/zegrapher/package.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv
+, fetchFromGitHub
+, qt5
+, boost }:
+
+let
+  inherit (qt5) qmake wrapQtAppsHook;
+in
+stdenv.mkDerivation rec {
+  pname = "zegrapher";
+  version = "3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "AdelKS";
+    repo = "ZeGrapher";
+    rev = "v${version}";
+    sha256 = "sha256-OSQXm0gDI1zM2MBM4iiY43dthJcAZJkprklolsNMEvk=";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+  buildInputs = [
+    boost
+  ];
+
+  meta = with lib; {
+    homepage = "https://zegrapher.com/";
+    description = "Open source math plotter";
+    mainProgram = "ZeGrapher";
+    longDescription = ''
+      An open source, free and easy to use math plotter. It can plot functions,
+      sequences, parametric equations and data on the plane.
+    '';
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac40c890cd23..b8dfaea49976 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36314,8 +36314,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   });
 
-  zegrapher = libsForQt5.callPackage ../applications/science/math/zegrapher { };
-
   ### SCIENCE/MEDICINE
 
   dcmtk = callPackage ../applications/science/medicine/dcmtk { };
