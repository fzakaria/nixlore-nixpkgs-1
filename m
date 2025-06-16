From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] sl1-to-photon: move to pkgs/by-name
Date: Mon, 16 Jun 2025 20:23:32 +0000
Message-ID: <417345.patch.b513b2a6e67e@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345/commits/b513b2a6e67e50d1555047cf6171d638468e7c81
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/sl1-to-photon/default.nix            | 42 -------------------
 pkgs/by-name/sl/sl1-to-photon/package.nix     | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/misc/sl1-to-photon/default.nix
 create mode 100644 pkgs/by-name/sl/sl1-to-photon/package.nix

diff --git a/pkgs/applications/misc/sl1-to-photon/default.nix b/pkgs/applications/misc/sl1-to-photon/default.nix
deleted file mode 100644
index f763d9fcb90d..000000000000
--- a/pkgs/applications/misc/sl1-to-photon/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python312Packages,
-}:
-let
-  version = "0.1.3+";
-in
-python312Packages.buildPythonApplication rec {
-  pname = "sl1-to-photon";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "cab404";
-    repo = "SL1toPhoton";
-    rev = "7edc6ea99818622f5d49ac7af80ddd4916b8c19f";
-    sha256 = "ssFfjlBMi3FHosDBUA2gs71VUIBkEdPVcV3STNxmOIM=";
-  };
-
-  pythonPath = with python312Packages; [
-    pyphotonfile
-    pillow
-    numpy
-    pyside2
-    shiboken2
-  ];
-
-  format = "setuptools";
-
-  installPhase = ''
-    install -D -m 0755 SL1_to_Photon.py $out/bin/${pname}
-  '';
-
-  meta = with lib; {
-    maintainers = [ maintainers.cab404 ];
-    license = licenses.gpl3Plus;
-    description = "Tool for converting Slic3r PE's SL1 files to Photon files for the Anycubic Photon 3D-Printer";
-    homepage = "https://github.com/cab404/SL1toPhoton";
-    mainProgram = "sl1-to-photon";
-  };
-
-}
diff --git a/pkgs/by-name/sl/sl1-to-photon/package.nix b/pkgs/by-name/sl/sl1-to-photon/package.nix
new file mode 100644
index 000000000000..f763d9fcb90d
--- /dev/null
+++ b/pkgs/by-name/sl/sl1-to-photon/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  python312Packages,
+}:
+let
+  version = "0.1.3+";
+in
+python312Packages.buildPythonApplication rec {
+  pname = "sl1-to-photon";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "cab404";
+    repo = "SL1toPhoton";
+    rev = "7edc6ea99818622f5d49ac7af80ddd4916b8c19f";
+    sha256 = "ssFfjlBMi3FHosDBUA2gs71VUIBkEdPVcV3STNxmOIM=";
+  };
+
+  pythonPath = with python312Packages; [
+    pyphotonfile
+    pillow
+    numpy
+    pyside2
+    shiboken2
+  ];
+
+  format = "setuptools";
+
+  installPhase = ''
+    install -D -m 0755 SL1_to_Photon.py $out/bin/${pname}
+  '';
+
+  meta = with lib; {
+    maintainers = [ maintainers.cab404 ];
+    license = licenses.gpl3Plus;
+    description = "Tool for converting Slic3r PE's SL1 files to Photon files for the Anycubic Photon 3D-Printer";
+    homepage = "https://github.com/cab404/SL1toPhoton";
+    mainProgram = "sl1-to-photon";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 918e3cf05fd7..73c6de8f98c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2823,8 +2823,6 @@ with pkgs;
 
   dotnetfx40 = callPackage ../development/libraries/dotnetfx40 { };
 
-  sl1-to-photon = callPackage ../applications/misc/sl1-to-photon { };
-
   drone = callPackage ../development/tools/continuous-integration/drone { };
   drone-oss = callPackage ../development/tools/continuous-integration/drone {
     enableUnfree = false;
