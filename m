From: "samuel" <samworlds1231337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] init of qwhitesurgtkdecorations
Date: Mon, 16 Dec 2024 01:07:25 +0000
Message-ID: <365475.patch.c4d9841cb8b0@nixpkgs.nixlore.dev>
In-Reply-To: <365475@nixpkgs.nixlore.dev>
References: <365475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365475/commits/c4d9841cb8b0c5a169dd78fad47506fde9c7e423
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt.nix                   |  9 +++
 .../qw/qwhitesurgtkdecorations/package.nix    | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/qw/qwhitesurgtkdecorations/package.nix

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index ee771698323e..8ba0f8aabdae 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -30,6 +30,10 @@ let
       libsForQt5.qt5ct
       qt6Packages.qt6ct
     ];
+    whitesur = [
+      qwhitesurgtkdecorations
+      qwhitesurgtkdecorations-qt6
+    ];
   };
 
   stylePackages = with pkgs; {
@@ -131,6 +135,10 @@ in
             "qt6Packages"
             "qt6gtk2"
           ]
+          [
+            "qwhitesurgtkdecorations"
+            "qwhitesurgtkdecorations-qt6"
+          ]
         ];
         description = ''
           Selects the platform theme to use for Qt applications.
@@ -143,6 +151,7 @@ in
              application.
           - `qt5ct`: Use Qt style set using the [qt5ct](https://sourceforge.net/projects/qt5ct/)
              and [qt6ct](https://github.com/trialuser02/qt6ct) applications.
+          - 'whitesur': Use WhitesurGTK theme with [qwhitesurgtkdecorations](https://github.com/FengZhongShaoNian/QWhiteSurGtkDecorations)
         '';
       };
 
diff --git a/pkgs/by-name/qw/qwhitesurgtkdecorations/package.nix b/pkgs/by-name/qw/qwhitesurgtkdecorations/package.nix
new file mode 100644
index 000000000000..254f8553533a
--- /dev/null
+++ b/pkgs/by-name/qw/qwhitesurgtkdecorations/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt5,
+  qt6,
+  wayland,
+  nix-update-script,
+  useQt6 ? false,
+
+  # Shadows support on Qt5 requires the feature backported from Qt6:
+  # https://src.fedoraproject.org/rpms/qt5-qtwayland/blob/rawhide/f/qtwayland-decoration-support-backports-from-qt6.patch
+  qt5ShadowsSupport ? false,
+}:
+
+let
+  qt = if useQt6 then qt6 else qt5;
+  qtVersion = if useQt6 then "6" else "5";
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qwhitesurgtkdecorations";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "FengZhongShaoNian";
+    repo = "QWhiteSurGtkDecorations";
+    rev = finalAttrs.version;
+    hash = "sha256-dMwaLHAbpTBP8UvUvrW+CRBzgr11o+OAbsTW7AcnZsI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = with qt; [
+    qtbase
+    qtsvg
+    qtwayland
+    wayland
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags =
+    [
+      "-DQT_PLUGINS_DIR=${placeholder "out"}/${qt.qtbase.qtPluginPrefix}"
+    ]
+    ++ lib.optional useQt6 "-DUSE_QT6=true"
+    ++ lib.optional qt5ShadowsSupport "-DHAS_QT6_SUPPORT=true";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qt${qtVersion} decoration plugin implementing WhiteSurGTK-like client-side decorations. This project is modified based on the QAdwaitaDecorations project. Some of the icon resources used in this project come from WhiteSur-gtk-theme.";
+    homepage = "https://github.com/FengZhongShaoNian/QWhiteSurGtkDecorations";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ sjhaleprogrammer ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d203cce4a970..4d0e1a3a4764 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10665,6 +10665,10 @@ with pkgs;
   qgnomeplatform-qt6 = qt6Packages.callPackage ../development/libraries/qgnomeplatform {
     useQt6 = true;
   };
+  
+  qwhitesurgtkdecorations-qt6 = callPackage ../by-name/qw/qwhitesurgtkdecorations/package.nix {
+    useQt6 = true;
+  };
 
   randomx = darwin.apple_sdk_11_0.callPackage ../development/libraries/randomx { };
 
