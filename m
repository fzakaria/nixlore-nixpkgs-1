From: "jackyliu16" <18922251299@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] realvnc-vnc-viewer: move to by-name/
Date: Mon, 08 Jul 2024 12:45:23 +0000
Message-ID: <325536.patch.9ab658e703b4@nixpkgs.nixlore.dev>
In-Reply-To: <325536@nixpkgs.nixlore.dev>
References: <325536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325536/commits/9ab658e703b48e656fb36c6c444f1aa9ae94fb9d
X-GitHub-Login: dotlambda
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
index 000000000000..4bd6869d2def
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
+      sha256 = "0k72fdnx1zmyi9z5n3lazc7s70gcddxq0s73akp0al0y9hzq9prh";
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
index 000000000000..552b1dc03539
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
+      sha256 = "sha256-Ull9iNi8NxB12YwEThWE0P9k1xOV2LZnebuRrVH/zwI=";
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
index 000000000000..9776ececcfd2
--- /dev/null
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
@@ -0,0 +1,24 @@
+{ lib
+, stdenv
+, callPackage
+}:
+let
+  pname = "realvnc-vnc-viewer";
+  version = "7.5.1";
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
index 4bd6869d2def..000000000000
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
-      sha256 = "0k72fdnx1zmyi9z5n3lazc7s70gcddxq0s73akp0al0y9hzq9prh";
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
index 9776ececcfd2..000000000000
--- a/pkgs/tools/admin/realvnc-vnc-viewer/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, stdenv
-, callPackage
-}:
-let
-  pname = "realvnc-vnc-viewer";
-  version = "7.5.1";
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
index 552b1dc03539..000000000000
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
-      sha256 = "sha256-Ull9iNi8NxB12YwEThWE0P9k1xOV2LZnebuRrVH/zwI=";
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
index 8112217897fe..009e8f52f6e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12293,8 +12293,6 @@ with pkgs;
 
   rtss = callPackage ../development/tools/misc/rtss { };
 
-  realvnc-vnc-viewer = callPackage ../tools/admin/realvnc-vnc-viewer { };
-
   re-isearch = callPackage ../applications/search/re-isearch { };
 
   reason-shell = callPackage ../applications/science/misc/reason-shell { };
