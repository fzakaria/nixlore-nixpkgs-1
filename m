From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpc-qt: migrate to by-name
Date: Thu, 10 Jul 2025 17:48:37 +0000
Message-ID: <424114.patch.7b6bfb89a3b2@nixpkgs.nixlore.dev>
In-Reply-To: <424114@nixpkgs.nixlore.dev>
References: <424114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424114/commits/7b6bfb89a3b2dcddb86a6052f533c2a9a0567607
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpc-qt/default.nix | 59 ----------------------
 pkgs/by-name/mp/mpc-qt/package.nix         | 56 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 56 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/video/mpc-qt/default.nix
 create mode 100644 pkgs/by-name/mp/mpc-qt/package.nix

diff --git a/pkgs/applications/video/mpc-qt/default.nix b/pkgs/applications/video/mpc-qt/default.nix
deleted file mode 100644
index 7868257ffda7..000000000000
--- a/pkgs/applications/video/mpc-qt/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  qmake,
-  qttools,
-  qtbase,
-  mpv,
-  wrapQtAppsHook,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mpc-qt";
-  version = "24.12.1-flatpak";
-
-  src = fetchFromGitHub {
-    owner = "mpc-qt";
-    repo = "mpc-qt";
-    rev = "v${version}";
-    hash = "sha256-gn94kVs3Lbd+ggj4jTacHpmnVO2lH/QDhFk+hJC1N/c=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    mpv
-  ];
-
-  postPatch = ''
-    substituteInPlace lconvert.pri --replace "qtPrepareTool(LCONVERT, lconvert)" "qtPrepareTool(LCONVERT, lconvert, , , ${qttools}/bin)"
-  '';
-
-  postConfigure = ''
-    substituteInPlace Makefile --replace ${qtbase}/bin/lrelease ${qttools.dev}/bin/lrelease
-  '';
-
-  qmakeFlags = [
-    "MPCQT_VERSION=${version}"
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  meta = with lib; {
-    description = "Media Player Classic Qute Theater";
-    homepage = "https://mpc-qt.github.io";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-    maintainers = with maintainers; [ romildo ];
-    mainProgram = "mpc-qt";
-  };
-}
diff --git a/pkgs/by-name/mp/mpc-qt/package.nix b/pkgs/by-name/mp/mpc-qt/package.nix
new file mode 100644
index 000000000000..1d4ebaf8bf68
--- /dev/null
+++ b/pkgs/by-name/mp/mpc-qt/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  qt6Packages,
+  mpv,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mpc-qt";
+  version = "24.12.1-flatpak";
+
+  src = fetchFromGitHub {
+    owner = "mpc-qt";
+    repo = "mpc-qt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gn94kVs3Lbd+ggj4jTacHpmnVO2lH/QDhFk+hJC1N/c=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6Packages.qmake
+    qt6Packages.qttools
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    mpv
+  ];
+
+  postPatch = ''
+    substituteInPlace lconvert.pri --replace "qtPrepareTool(LCONVERT, lconvert)" "qtPrepareTool(LCONVERT, lconvert, , , ${qt6Packages.qttools}/bin)"
+  '';
+
+  postConfigure = ''
+    substituteInPlace Makefile --replace ${qt6Packages.qtbase}/bin/lrelease ${qt6Packages.qttools.dev}/bin/lrelease
+  '';
+
+  qmakeFlags = [
+    "MPCQT_VERSION=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Media Player Classic Qute Theater";
+    homepage = "https://mpc-qt.github.io";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
+    maintainers = with lib.maintainers; [ romildo ];
+    mainProgram = "mpc-qt";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16a3b83a96c0..90836837392c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13190,8 +13190,6 @@ with pkgs;
   # a somewhat more maintained fork of ympd
   memento = qt6Packages.callPackage ../applications/video/memento { };
 
-  mpc-qt = qt6Packages.callPackage ../applications/video/mpc-qt { };
-
   mplayer = callPackage ../applications/video/mplayer (
     {
       libdvdnav = libdvdnav_4_2_1;
