From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alibuild: move to by-name
Date: Mon, 14 Apr 2025 20:57:13 +0000
Message-ID: <398674.patch.f161e2ab2586@nixpkgs.nixlore.dev>
In-Reply-To: <398674@nixpkgs.nixlore.dev>
References: <398674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398674/commits/f161e2ab25867ce710c811414a1e789966269ab0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alibuild/package.nix          | 42 +++++++++++++++++++
 .../tools/build-managers/alibuild/default.nix | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/al/alibuild/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/alibuild/default.nix

diff --git a/pkgs/by-name/al/alibuild/package.nix b/pkgs/by-name/al/alibuild/package.nix
new file mode 100644
index 000000000000..d9315f52f68c
--- /dev/null
+++ b/pkgs/by-name/al/alibuild/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "alibuild";
+  version = "1.17.18";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-771XCMYNJsQzD7rb/7q5rheeIL8X2bvMWwLkA40CJ9Y=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = with python3Packages; [ pip ];
+
+  dependencies = with python3Packages; [
+    requests
+    pyyaml
+    boto3
+    jinja2
+    distro
+  ];
+
+  pythonRelaxDeps = [ "boto3" ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://alisw.github.io/alibuild/";
+    description = "Build tool for ALICE experiment software";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ktf ];
+  };
+}
diff --git a/pkgs/development/tools/build-managers/alibuild/default.nix b/pkgs/development/tools/build-managers/alibuild/default.nix
deleted file mode 100644
index d9315f52f68c..000000000000
--- a/pkgs/development/tools/build-managers/alibuild/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "alibuild";
-  version = "1.17.18";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-771XCMYNJsQzD7rb/7q5rheeIL8X2bvMWwLkA40CJ9Y=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-    setuptools-scm
-  ];
-
-  nativeBuildInputs = with python3Packages; [ pip ];
-
-  dependencies = with python3Packages; [
-    requests
-    pyyaml
-    boto3
-    jinja2
-    distro
-  ];
-
-  pythonRelaxDeps = [ "boto3" ];
-
-  doCheck = false;
-
-  meta = {
-    homepage = "https://alisw.github.io/alibuild/";
-    description = "Build tool for ALICE experiment software";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ ktf ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3fa34e71acb..a3160cfdd846 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19438,8 +19438,6 @@ with pkgs;
 
   openbsd = callPackage ../os-specific/bsd/openbsd { };
 
-  alibuild = callPackage ../development/tools/build-managers/alibuild { };
-
   bcompare = libsForQt5.callPackage ../applications/version-management/bcompare { };
 
   xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
