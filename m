From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] realvnc-vnc-viewer: relocate to pkgs/by-name
Date: Sat, 06 Jul 2024 12:35:00 +0000
Message-ID: <325029.patch.b48fec5aa11e@nixpkgs.nixlore.dev>
In-Reply-To: <325029@nixpkgs.nixlore.dev>
References: <325029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325029/commits/b48fec5aa11e5bfdb2df925fa3994aad4ee62fce
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix | 29 ++++++++++++
 pkgs/by-name/re/realvnc-vnc-viewer/linux.nix  | 47 +++++++++++++++++++
 .../by-name/re/realvnc-vnc-viewer/package.nix | 24 ++++++++++
 .../tools/admin/realvnc-vnc-viewer/darwin.nix | 29 ------------
 .../admin/realvnc-vnc-viewer/default.nix      | 24 ----------
 pkgs/tools/admin/realvnc-vnc-viewer/linux.nix | 47 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 100 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
 create mode 100644 pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
 create mode 100644 pkgs/by-name/re/realvnc-vnc-viewer/package.nix
 delete mode 100644 pkgs/tools/admin/realvnc-vnc-viewer/darwin.nix
 delete mode 100644 pkgs/tools/admin/realvnc-vnc-viewer/default.nix
 delete mode 100644 pkgs/tools/admin/realvnc-vnc-viewer/linux.nix

diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
new file mode 100644
index 000000000000..f5b2a2dd6650
--- /dev/null
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, undmg
+, pname
+, version
+, meta
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version meta;
+
+  src = fetchurl rec {
+      name = "VNC-Viewer-${finalAttrs.version}-MacOSX-universal.dmg";
+      url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
+      sha256 = "haD2QsBF9Dps1V/2tkkALAc7+kUY3PSNj7BjTIqnNcU=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
new file mode 100644
index 000000000000..9b218bce9303
--- /dev/null
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, rpmextract
+, libX11
+, libXext
+, pname
+, version
+, meta
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src = rec {
+    "x86_64-linux" = fetchurl rec {
+      name = "VNC-Viewer-${finalAttrs.version}-Linux-x64.rpm";
+      url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
+      sha256 = "sha256-KJZbH3mfxuyUslkYvB/RKquEsB7ayJSv6yNqfLmAsGI=";
+    };
+  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [ autoPatchelfHook rpmextract ];
+  buildInputs = [ libX11 libXext stdenv.cc.cc.libgcc or null ];
+
+  unpackPhase = ''
+    rpmextract $src
+  '';
+
+  postPatch = ''
+    substituteInPlace ./usr/share/applications/realvnc-vncviewer.desktop \
+      --replace /usr/share/icons/hicolor/48x48/apps/vncviewer48x48.png vncviewer48x48.png
+    substituteInPlace ./usr/share/mimelnk/application/realvnc-vncviewer-mime.desktop \
+      --replace /usr/share/icons/hicolor/48x48/apps/vncviewer48x48.png vncviewer48x48.png
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mv usr $out
+
+    runHook postInstall
+  '';
+
+  meta = meta // { mainProgram = "vncviewer"; };
+})
diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/package.nix b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
new file mode 100644
index 000000000000..622b4243e238
--- /dev/null
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
@@ -0,0 +1,24 @@
+{ lib
+, stdenv
+, callPackage
+}:
+let
+  pname = "realvnc-vnc-viewer";
+  version = "7.12.0";
+
+  meta = with lib; {
+    description = "VNC remote desktop client software by RealVNC";
+    homepage = "https://www.realvnc.com/en/connect/download/viewer/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = {
+      fullName = "VNC Connect End User License Agreement";
+      url = "https://static.realvnc.com/media/documents/LICENSE-4.0a_en.pdf";
+      free = false;
+    };
+    maintainers = with maintainers; [ emilytrau onedragon ];
+    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
+    mainProgram = "vncviewer";
+  };
+in
+if stdenv.isDarwin then callPackage ./darwin.nix { inherit pname version meta; }
+else callPackage ./linux.nix { inherit pname version meta; }
diff --git a/pkgs/tools/admin/realvnc-vnc-viewer/darwin.nix b/pkgs/tools/admin/realvnc-vnc-viewer/darwin.nix
deleted file mode 100644
index f5b2a2dd6650..000000000000
--- a/pkgs/tools/admin/realvnc-vnc-viewer/darwin.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-, undmg
-, pname
-, version
-, meta
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit pname version meta;
-
-  src = fetchurl rec {
-      name = "VNC-Viewer-${finalAttrs.version}-MacOSX-universal.dmg";
-      url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
-      sha256 = "haD2QsBF9Dps1V/2tkkALAc7+kUY3PSNj7BjTIqnNcU=";
-  };
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ undmg ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r *.app $out/Applications
-
-    runHook postInstall
-  '';
-})
diff --git a/pkgs/tools/admin/realvnc-vnc-viewer/default.nix b/pkgs/tools/admin/realvnc-vnc-viewer/default.nix
deleted file mode 100644
index 622b4243e238..000000000000
--- a/pkgs/tools/admin/realvnc-vnc-viewer/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, stdenv
-, callPackage
-}:
-let
-  pname = "realvnc-vnc-viewer";
-  version = "7.12.0";
-
-  meta = with lib; {
-    description = "VNC remote desktop client software by RealVNC";
-    homepage = "https://www.realvnc.com/en/connect/download/viewer/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = {
-      fullName = "VNC Connect End User License Agreement";
-      url = "https://static.realvnc.com/media/documents/LICENSE-4.0a_en.pdf";
-      free = false;
-    };
-    maintainers = with maintainers; [ emilytrau onedragon ];
-    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
-    mainProgram = "vncviewer";
-  };
-in
-if stdenv.isDarwin then callPackage ./darwin.nix { inherit pname version meta; }
-else callPackage ./linux.nix { inherit pname version meta; }
diff --git a/pkgs/tools/admin/realvnc-vnc-viewer/linux.nix b/pkgs/tools/admin/realvnc-vnc-viewer/linux.nix
deleted file mode 100644
index 9b218bce9303..000000000000
--- a/pkgs/tools/admin/realvnc-vnc-viewer/linux.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, autoPatchelfHook
-, rpmextract
-, libX11
-, libXext
-, pname
-, version
-, meta
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
-  src = rec {
-    "x86_64-linux" = fetchurl rec {
-      name = "VNC-Viewer-${finalAttrs.version}-Linux-x64.rpm";
-      url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
-      sha256 = "sha256-KJZbH3mfxuyUslkYvB/RKquEsB7ayJSv6yNqfLmAsGI=";
-    };
-  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  nativeBuildInputs = [ autoPatchelfHook rpmextract ];
-  buildInputs = [ libX11 libXext stdenv.cc.cc.libgcc or null ];
-
-  unpackPhase = ''
-    rpmextract $src
-  '';
-
-  postPatch = ''
-    substituteInPlace ./usr/share/applications/realvnc-vncviewer.desktop \
-      --replace /usr/share/icons/hicolor/48x48/apps/vncviewer48x48.png vncviewer48x48.png
-    substituteInPlace ./usr/share/mimelnk/application/realvnc-vncviewer-mime.desktop \
-      --replace /usr/share/icons/hicolor/48x48/apps/vncviewer48x48.png vncviewer48x48.png
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mv usr $out
-
-    runHook postInstall
-  '';
-
-  meta = meta // { mainProgram = "vncviewer"; };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13e3e0892afe..30f23ff13852 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12269,8 +12269,6 @@ with pkgs;
 
   rtss = callPackage ../development/tools/misc/rtss { };
 
-  realvnc-vnc-viewer = callPackage ../tools/admin/realvnc-vnc-viewer { };
-
   re-isearch = callPackage ../applications/search/re-isearch { };
 
   reason-shell = callPackage ../applications/science/misc/reason-shell { };
