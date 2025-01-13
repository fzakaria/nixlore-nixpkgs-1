From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {libqalculate,qalculate-gtk,qalculate-qt}: 5.4.0 -> 5.5.0
Date: Mon, 13 Jan 2025 18:28:32 +0000
Message-ID: <373519.patch.ad0c23019c38@nixpkgs.nixlore.dev>
In-Reply-To: <373519@nixpkgs.nixlore.dev>
References: <373519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373519/commits/ad0c23019c380694edc9a3418d65d874e021aa6f
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/qalculate-qt/default.nix     | 59 -------------------
 pkgs/by-name/li/libqalculate/package.nix      |  4 +-
 pkgs/by-name/qa/qalculate-gtk/package.nix     |  4 +-
 pkgs/by-name/qa/qalculate-qt/package.nix      | 57 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 61 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/science/math/qalculate-qt/default.nix
 create mode 100644 pkgs/by-name/qa/qalculate-qt/package.nix

diff --git a/pkgs/applications/science/math/qalculate-qt/default.nix b/pkgs/applications/science/math/qalculate-qt/default.nix
deleted file mode 100644
index 2f6992de6927..000000000000
--- a/pkgs/applications/science/math/qalculate-qt/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  intltool,
-  pkg-config,
-  qmake,
-  wrapQtAppsHook,
-  libqalculate,
-  qtbase,
-  qttools,
-  qtsvg,
-  qtwayland,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qalculate-qt";
-  version = "5.4.0";
-
-  src = fetchFromGitHub {
-    owner = "qalculate";
-    repo = "qalculate-qt";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Tpb/ZN5p3JfPug9NpBHguOi6Okek+g87orD4ISkV+ac=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    intltool
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    libqalculate
-    qtbase
-    qtsvg
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
-
-  postPatch = ''
-    substituteInPlace qalculate-qt.pro\
-      --replace "LRELEASE" "${qttools.dev}/bin/lrelease"
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/bin/qalculate-qt.app $out/Applications
-    makeWrapper $out/{Applications/qalculate-qt.app/Contents/MacOS,bin}/qalculate-qt
-  '';
-
-  meta = with lib; {
-    description = "Ultimate desktop calculator";
-    homepage = "http://qalculate.github.io";
-    maintainers = with maintainers; [ _4825764518 ];
-    license = licenses.gpl2Plus;
-    mainProgram = "qalculate-qt";
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/li/libqalculate/package.nix b/pkgs/by-name/li/libqalculate/package.nix
index 81f3d993f852..d4f2af8e42e9 100644
--- a/pkgs/by-name/li/libqalculate/package.nix
+++ b/pkgs/by-name/li/libqalculate/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libqalculate";
-  version = "5.4.0.1";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "qalculate";
     repo = "libqalculate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cx0pl3OEA/dANcGW3obvEnAiR06IcZedyCACwibNThg=";
+    hash = "sha256-lyewx2dc8EywDvLnOkbrys5ObMR7BkEppN/cpWHPBbg=";
   };
 
   outputs = [
diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
index c1ee7e570322..536607034185 100644
--- a/pkgs/by-name/qa/qalculate-gtk/package.nix
+++ b/pkgs/by-name/qa/qalculate-gtk/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qalculate-gtk";
-  version = "5.4.0";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "qalculate";
     repo = "qalculate-gtk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YZfjZxuYnpmIh9dKk1ggLgwww6gCP9F0MnY8BBOWiB0=";
+    hash = "sha256-9/fj+dwnEpbfcqBDQowhU4ltr/h43NQYTMUQnLL4Ut8=";
   };
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/by-name/qa/qalculate-qt/package.nix b/pkgs/by-name/qa/qalculate-qt/package.nix
new file mode 100644
index 000000000000..8f34bd7ec63d
--- /dev/null
+++ b/pkgs/by-name/qa/qalculate-qt/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  intltool,
+  pkg-config,
+  qt6,
+  libqalculate,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qalculate-qt";
+  version = "5.5.0";
+
+  src = fetchFromGitHub {
+    owner = "qalculate";
+    repo = "qalculate-qt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IfdD3Nk+feLnILgEpccjEBlWfcW8ps7U+V7pTRG3LwM=";
+  };
+
+  nativeBuildInputs = with qt6; [
+    qmake
+    intltool
+    pkg-config
+    qttools
+    wrapQtAppsHook
+  ];
+  buildInputs =
+    with qt6;
+    [
+      libqalculate
+      qtbase
+      qtsvg
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
+
+  postPatch = ''
+    substituteInPlace qalculate-qt.pro\
+      --replace "LRELEASE" "${qt6.qttools.dev}/bin/lrelease"
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/qalculate-qt.app $out/Applications
+    makeWrapper $out/{Applications/qalculate-qt.app/Contents/MacOS,bin}/qalculate-qt
+  '';
+
+  meta = with lib; {
+    description = "Ultimate desktop calculator";
+    homepage = "http://qalculate.github.io";
+    maintainers = with maintainers; [ _4825764518 ];
+    license = licenses.gpl2Plus;
+    mainProgram = "qalculate-qt";
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 770d6c409fab..9941a572ba30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4869,8 +4869,6 @@ with pkgs;
 
   quickbms = pkgsi686Linux.callPackage ../tools/archivers/quickbms { };
 
-  qalculate-qt = qt6Packages.callPackage ../applications/science/math/qalculate-qt { };
-
   qastools = libsForQt5.callPackage ../tools/audio/qastools { };
 
   qdigidoc = libsForQt5.callPackage ../tools/security/qdigidoc { } ;
