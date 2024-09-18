From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] crocoddyl: move to pkgs/by-name
Date: Wed, 18 Sep 2024 08:12:13 +0000
Message-ID: <342751.patch.17d7e76bbdd3@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/17d7e76bbdd31d6cc2be1d9705b8d8dcfee3de41
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crocoddyl/package.nix         | 66 +++++++++++++++++++
 .../libraries/crocoddyl/default.nix           | 66 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/cr/crocoddyl/package.nix
 delete mode 100644 pkgs/development/libraries/crocoddyl/default.nix

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
new file mode 100644
index 000000000000..ac6efdc90c89
--- /dev/null
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, example-robot-data
+, pinocchio
+, pythonSupport ? false
+, python3Packages
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crocoddyl";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "loco-3d";
+    repo = "crocoddyl";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SVV9sleDXLm2QJmNgL25XLHC3y5bfKab4GSlE8jbT8w=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ] ++ lib.optionals pythonSupport [
+    python3Packages.python
+    python3Packages.pythonImportsCheckHook
+  ];
+
+  propagatedBuildInputs = lib.optionals (!pythonSupport) [
+    example-robot-data
+    pinocchio
+  ] ++ lib.optionals pythonSupport [
+    python3Packages.example-robot-data
+    python3Packages.pinocchio
+  ];
+
+  cmakeFlags = lib.optionals (!pythonSupport) [
+    "-DBUILD_EXAMPLES=OFF"
+    "-DBUILD_PYTHON_INTERFACE=OFF"
+  ];
+
+  prePatch = ''
+    substituteInPlace \
+      examples/CMakeLists.txt \
+      examples/log/check_logfiles.sh \
+      --replace /bin/bash ${stdenv.shell}
+  '';
+
+  doCheck = true;
+  pythonImportsCheck = [
+    "crocoddyl"
+  ];
+  checkInputs = lib.optionals pythonSupport [
+    python3Packages.scipy
+  ];
+
+  meta = with lib; {
+    description = "Crocoddyl optimal control library";
+    homepage = "https://github.com/loco-3d/crocoddyl";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ nim65s wegank ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/crocoddyl/default.nix b/pkgs/development/libraries/crocoddyl/default.nix
deleted file mode 100644
index ac6efdc90c89..000000000000
--- a/pkgs/development/libraries/crocoddyl/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, example-robot-data
-, pinocchio
-, pythonSupport ? false
-, python3Packages
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "crocoddyl";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "loco-3d";
-    repo = "crocoddyl";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-SVV9sleDXLm2QJmNgL25XLHC3y5bfKab4GSlE8jbT8w=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-  ] ++ lib.optionals pythonSupport [
-    python3Packages.python
-    python3Packages.pythonImportsCheckHook
-  ];
-
-  propagatedBuildInputs = lib.optionals (!pythonSupport) [
-    example-robot-data
-    pinocchio
-  ] ++ lib.optionals pythonSupport [
-    python3Packages.example-robot-data
-    python3Packages.pinocchio
-  ];
-
-  cmakeFlags = lib.optionals (!pythonSupport) [
-    "-DBUILD_EXAMPLES=OFF"
-    "-DBUILD_PYTHON_INTERFACE=OFF"
-  ];
-
-  prePatch = ''
-    substituteInPlace \
-      examples/CMakeLists.txt \
-      examples/log/check_logfiles.sh \
-      --replace /bin/bash ${stdenv.shell}
-  '';
-
-  doCheck = true;
-  pythonImportsCheck = [
-    "crocoddyl"
-  ];
-  checkInputs = lib.optionals pythonSupport [
-    python3Packages.scipy
-  ];
-
-  meta = with lib; {
-    description = "Crocoddyl optimal control library";
-    homepage = "https://github.com/loco-3d/crocoddyl";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ nim65s wegank ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab75913571da..9ae026075589 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19663,8 +19663,6 @@ with pkgs;
 
   croaring = callPackage ../development/libraries/croaring { };
 
-  crocoddyl = callPackage ../development/libraries/crocoddyl { };
-
   crossguid = callPackage ../development/libraries/crossguid { };
 
   cryptopp = callPackage ../development/libraries/crypto++ { };
