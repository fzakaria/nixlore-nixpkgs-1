From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mlv-app: move to by-name
Date: Tue, 22 Apr 2025 03:15:16 +0000
Message-ID: <400723.patch.d9264f796b0b@nixpkgs.nixlore.dev>
In-Reply-To: <400723@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723/commits/d9264f796b0b1f43a3312c89d7869ddace60dde0
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mlv-app/default.nix | 68 ---------------------
 pkgs/by-name/ml/mlv-app/package.nix         | 68 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/video/mlv-app/default.nix
 create mode 100644 pkgs/by-name/ml/mlv-app/package.nix

diff --git a/pkgs/applications/video/mlv-app/default.nix b/pkgs/applications/video/mlv-app/default.nix
deleted file mode 100644
index 609066e0927a..000000000000
--- a/pkgs/applications/video/mlv-app/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  libsForQt5,
-  writableTmpDirAsHomeHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mlv-app";
-  version = "1.15";
-
-  src = fetchFromGitHub {
-    owner = "ilia3101";
-    repo = "MLV-App";
-    rev = "QTv${finalAttrs.version}";
-    hash = "sha256-boYnIGDowV4yRxdE98U5ngeAwqi5HTRDFh5gVwW/kN8=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/ilia3101/MLV-App/commit/b7643b1031955f085ade30e27974ddd889a4641f.patch";
-      hash = "sha256-DQkoB+fjshWDLzKouhEQXzpqn78WL+eqo5oTfE9ltEk=";
-    })
-  ];
-
-  qmakeFlags = [ "MLVApp.pro" ];
-
-  preConfigure = ''
-    cd platform/qt/
-  '';
-
-  nativeBuildInputs = [
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qmake
-    writableTmpDirAsHomeHook
-  ];
-  buildInputs = [
-    libsForQt5.qtmultimedia
-    libsForQt5.qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    wrapQtApp "$out/bin/mlvapp"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm555 -t $out/bin                mlvapp
-    install -Dm444 -t $out/share/applications mlvapp.desktop
-    install -Dm444 -t $out/share/icons/hicolor/512x512/apps RetinaIMG/MLVAPP.png
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "All in one MLV processing app that is pretty great";
-    homepage = "https://mlv.app";
-    downloadPage = "https://github.com/ilia3101/MLV-App";
-    changelog = "https://github.com/ilia3101/MLV-App/releases/tag/QTv${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "mlvapp";
-  };
-})
diff --git a/pkgs/by-name/ml/mlv-app/package.nix b/pkgs/by-name/ml/mlv-app/package.nix
new file mode 100644
index 000000000000..609066e0927a
--- /dev/null
+++ b/pkgs/by-name/ml/mlv-app/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  libsForQt5,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mlv-app";
+  version = "1.15";
+
+  src = fetchFromGitHub {
+    owner = "ilia3101";
+    repo = "MLV-App";
+    rev = "QTv${finalAttrs.version}";
+    hash = "sha256-boYnIGDowV4yRxdE98U5ngeAwqi5HTRDFh5gVwW/kN8=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/ilia3101/MLV-App/commit/b7643b1031955f085ade30e27974ddd889a4641f.patch";
+      hash = "sha256-DQkoB+fjshWDLzKouhEQXzpqn78WL+eqo5oTfE9ltEk=";
+    })
+  ];
+
+  qmakeFlags = [ "MLVApp.pro" ];
+
+  preConfigure = ''
+    cd platform/qt/
+  '';
+
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qmake
+    writableTmpDirAsHomeHook
+  ];
+  buildInputs = [
+    libsForQt5.qtmultimedia
+    libsForQt5.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    wrapQtApp "$out/bin/mlvapp"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 -t $out/bin                mlvapp
+    install -Dm444 -t $out/share/applications mlvapp.desktop
+    install -Dm444 -t $out/share/icons/hicolor/512x512/apps RetinaIMG/MLVAPP.png
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "All in one MLV processing app that is pretty great";
+    homepage = "https://mlv.app";
+    downloadPage = "https://github.com/ilia3101/MLV-App";
+    changelog = "https://github.com/ilia3101/MLV-App/releases/tag/QTv${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "mlvapp";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dca6413946d1..03e8cceefac1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10549,8 +10549,6 @@ with pkgs;
 
   mlt = darwin.apple_sdk_11_0.callPackage ../development/libraries/mlt { };
 
-  mlv-app = callPackage ../applications/video/mlv-app { };
-
   mpeg2dec = libmpeg2;
 
   msoffcrypto-tool = with python3.pkgs; toPythonApplication msoffcrypto-tool;
