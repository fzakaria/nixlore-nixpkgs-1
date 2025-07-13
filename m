From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cubiomes-viewer: move to pkgs/by-name/
Date: Sun, 13 Jul 2025 06:47:57 +0000
Message-ID: <424754.patch.b371bd749f17@nixpkgs.nixlore.dev>
In-Reply-To: <424754@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754/commits/b371bd749f17d092918baba4ea589a8cf6b4a762
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cubiomes-viewer/default.nix          | 70 -------------------
 pkgs/by-name/cu/cubiomes-viewer/package.nix   | 67 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 67 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/misc/cubiomes-viewer/default.nix
 create mode 100644 pkgs/by-name/cu/cubiomes-viewer/package.nix

diff --git a/pkgs/applications/misc/cubiomes-viewer/default.nix b/pkgs/applications/misc/cubiomes-viewer/default.nix
deleted file mode 100644
index eafd42bf38e9..000000000000
--- a/pkgs/applications/misc/cubiomes-viewer/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtbase,
-  qmake,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cubiomes-viewer";
-  version = "4.1.2";
-
-  src = fetchFromGitHub {
-    owner = "Cubitect";
-    repo = pname;
-    rev = version;
-    hash = "sha256-izDKS08LNT2rV5rIxlWRHevJAKEbAVzekjfZy0Oen1I=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    substituteInPlace cubiomes-viewer.pro \
-      --replace '$$[QT_INSTALL_BINS]/lupdate' lupdate \
-      --replace '$$[QT_INSTALL_BINS]/lrelease' lrelease
-  '';
-
-  buildInputs = [
-    qtbase
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  preBuild = ''
-    # QMAKE_PRE_LINK is not executed (I dont know why)
-    make -C ./cubiomes libcubiomes CFLAGS="-DSTRUCT_CONFIG_OVERRIDE=1" all
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp cubiomes-viewer $out/bin
-
-    mkdir -p $out/share/{pixmaps,applications}
-    cp rc/icons/map.png $out/share/pixmaps/com.github.cubitect.cubiomes-viewer.png
-    cp etc/com.github.cubitect.cubiomes-viewer.desktop $out/share/applications
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    homepage = "https://github.com/Cubitect/cubiomes-viewer";
-    description = "Graphical Minecraft seed finder and map viewer";
-    mainProgram = "cubiomes-viewer";
-    longDescription = ''
-      Cubiomes Viewer provides a graphical interface for the efficient and flexible seed-finding
-      utilities provided by cubiomes and a map viewer for the Minecraft biomes and structure generation.
-    '';
-    platforms = platforms.all;
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ hqurve ];
-  };
-}
diff --git a/pkgs/by-name/cu/cubiomes-viewer/package.nix b/pkgs/by-name/cu/cubiomes-viewer/package.nix
new file mode 100644
index 000000000000..fad763af0574
--- /dev/null
+++ b/pkgs/by-name/cu/cubiomes-viewer/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cubiomes-viewer";
+  version = "4.1.2";
+
+  src = fetchFromGitHub {
+    owner = "Cubitect";
+    repo = pname;
+    rev = version;
+    hash = "sha256-izDKS08LNT2rV5rIxlWRHevJAKEbAVzekjfZy0Oen1I=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace cubiomes-viewer.pro \
+      --replace '$$[QT_INSTALL_BINS]/lupdate' lupdate \
+      --replace '$$[QT_INSTALL_BINS]/lrelease' lrelease
+  '';
+
+  buildInputs = [
+    qt5.qtbase
+  ];
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  preBuild = ''
+    # QMAKE_PRE_LINK is not executed (I dont know why)
+    make -C ./cubiomes libcubiomes CFLAGS="-DSTRUCT_CONFIG_OVERRIDE=1" all
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp cubiomes-viewer $out/bin
+
+    mkdir -p $out/share/{pixmaps,applications}
+    cp rc/icons/map.png $out/share/pixmaps/com.github.cubitect.cubiomes-viewer.png
+    cp etc/com.github.cubitect.cubiomes-viewer.desktop $out/share/applications
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    broken = stdenv.hostPlatform.isDarwin;
+    homepage = "https://github.com/Cubitect/cubiomes-viewer";
+    description = "Graphical Minecraft seed finder and map viewer";
+    mainProgram = "cubiomes-viewer";
+    longDescription = ''
+      Cubiomes Viewer provides a graphical interface for the efficient and flexible seed-finding
+      utilities provided by cubiomes and a map viewer for the Minecraft biomes and structure generation.
+    '';
+    platforms = platforms.all;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ hqurve ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80a1ad392d14..18cfb16758c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7110,8 +7110,6 @@ with pkgs;
 
   ctagsWrapped = callPackage ../development/tools/misc/ctags/wrapped.nix { };
 
-  cubiomes-viewer = libsForQt5.callPackage ../applications/misc/cubiomes-viewer { };
-
   # can't use override - it triggers infinite recursion
   cmakeMinimal = callPackage ../by-name/cm/cmake/package.nix {
     isMinimalBuild = true;
