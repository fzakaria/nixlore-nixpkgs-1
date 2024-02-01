From: "Lux" <lux@lux.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] aliza: can't have it in by-name
Date: Thu, 01 Feb 2024 22:44:02 +0000
Message-ID: <285657.patch.fa993737c3f8@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657/commits/fa993737c3f8395b3aa4d115258c400d89a00013
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/medicine/aliza/default.nix        | 52 +++++++++++++++++++
 pkgs/by-name/al/aliza/package.nix             | 52 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/applications/science/medicine/aliza/default.nix
 delete mode 100644 pkgs/by-name/al/aliza/package.nix

diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
new file mode 100644
index 000000000000..5b8368e94d6a
--- /dev/null
+++ b/pkgs/applications/science/medicine/aliza/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, wrapQtAppsHook
+, itk
+, cmake
+, qtbase
+}:
+
+stdenv.mkDerivation rec {
+  pname = "aliza";
+  version = "1.9.7";
+
+  src = fetchFromGitHub {
+    owner = "AlizaMedicalImaging";
+    repo = "AlizaMS";
+    rev = "v${version}";
+    hash = "sha256-bambl3NP42KEwh6NPb8jhQlGqaUCSt6QuzUmmBnEAQw=";
+  };
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    itk
+    cmake
+    qtbase
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE:STRING=Release"
+    "-DALIZA_QT_VERSION:STRING=5"
+    "-DITK_DIR:STRING=${itk}"
+    "-DMDCM_USE_SYSTEM_ZLIB:BOOL=ON"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 ./bin/* -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Aliza MS DICOM Viewer";
+    homepage = "https://www.aliza-dicom-viewer.com/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ lux ];
+    platforms = platforms.linux;
+    mainProgram = "alizams";
+  };
+}
diff --git a/pkgs/by-name/al/aliza/package.nix b/pkgs/by-name/al/aliza/package.nix
deleted file mode 100644
index 5b8368e94d6a..000000000000
--- a/pkgs/by-name/al/aliza/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, wrapQtAppsHook
-, itk
-, cmake
-, qtbase
-}:
-
-stdenv.mkDerivation rec {
-  pname = "aliza";
-  version = "1.9.7";
-
-  src = fetchFromGitHub {
-    owner = "AlizaMedicalImaging";
-    repo = "AlizaMS";
-    rev = "v${version}";
-    hash = "sha256-bambl3NP42KEwh6NPb8jhQlGqaUCSt6QuzUmmBnEAQw=";
-  };
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    itk
-    cmake
-    qtbase
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE:STRING=Release"
-    "-DALIZA_QT_VERSION:STRING=5"
-    "-DITK_DIR:STRING=${itk}"
-    "-DMDCM_USE_SYSTEM_ZLIB:BOOL=ON"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm555 ./bin/* -t $out/bin
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Aliza MS DICOM Viewer";
-    homepage = "https://www.aliza-dicom-viewer.com/";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ lux ];
-    platforms = platforms.linux;
-    mainProgram = "alizams";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb24ba6d03ea..e587947a0f34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39301,7 +39301,7 @@ with pkgs;
 
   ### SCIENCE/MEDICINE
 
-  aliza = libsForQt5.callPackage ../by-name/al/aliza/package.nix { };
+  aliza = libsForQt5.callPackage ../applications/science/medicine/aliza { };
 
   dcmtk = callPackage ../applications/science/medicine/dcmtk { };
 
