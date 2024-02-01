From: "Lux" <lux@lux.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aliza: init at 1.9.7
Date: Thu, 01 Feb 2024 22:44:01 +0000
Message-ID: <285657.patch.ac24a2e89a76@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657/commits/ac24a2e89a76b6408fa0ff896ea38bd2ac7617c4
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to have aliza, but it was removed because it needed gtk4, was not build form source, and broke. We now build aliza from source and with gtk5.

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/by-name/al/aliza/package.nix | 52 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/al/aliza/package.nix

diff --git a/pkgs/by-name/al/aliza/package.nix b/pkgs/by-name/al/aliza/package.nix
new file mode 100644
index 000000000000..5b8368e94d6a
--- /dev/null
+++ b/pkgs/by-name/al/aliza/package.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6710e1f22c60..cb24ba6d03ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39301,6 +39301,8 @@ with pkgs;
 
   ### SCIENCE/MEDICINE
 
+  aliza = libsForQt5.callPackage ../by-name/al/aliza/package.nix { };
+
   dcmtk = callPackage ../applications/science/medicine/dcmtk { };
 
   xmedcon = callPackage ../applications/science/medicine/xmedcon { };
