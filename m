From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] wyoming-openwakeword: move to by-name
Date: Wed, 11 Dec 2024 16:52:50 +0000
Message-ID: <364274.patch.96633b3bdc1e@nixpkgs.nixlore.dev>
In-Reply-To: <364274@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274/commits/96633b3bdc1e05c5098d9ab95fab11d71cb2def4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wy/wyoming-openwakeword/package.nix       | 48 +++++++++++++++++++
 pkgs/tools/audio/wyoming/openwakeword.nix     | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/wy/wyoming-openwakeword/package.nix
 delete mode 100644 pkgs/tools/audio/wyoming/openwakeword.nix

diff --git a/pkgs/by-name/wy/wyoming-openwakeword/package.nix b/pkgs/by-name/wy/wyoming-openwakeword/package.nix
new file mode 100644
index 000000000000..83339d62cee5
--- /dev/null
+++ b/pkgs/by-name/wy/wyoming-openwakeword/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "wyoming-openwakeword";
+  version = "1.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "wyoming-openwakeword";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-5suYJ+Z6ofVAysoCdHi5b5K0JTYaqeFZ32Cm76wC5LU=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "wyoming"
+  ];
+
+  pythonRemoveDeps = [
+    "tflite-runtime-nightly"
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    tensorflow-bin
+    wyoming
+  ];
+
+  pythonImportsCheck = [
+    "wyoming_openwakeword"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/rhasspy/wyoming-openwakeword/blob/v${version}/CHANGELOG.md";
+    description = "Open source voice assistant toolkit for many human languages";
+    homepage = "https://github.com/rhasspy/wyoming-openwakeword";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    mainProgram = "wyoming-openwakeword";
+  };
+}
diff --git a/pkgs/tools/audio/wyoming/openwakeword.nix b/pkgs/tools/audio/wyoming/openwakeword.nix
deleted file mode 100644
index 83339d62cee5..000000000000
--- a/pkgs/tools/audio/wyoming/openwakeword.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "wyoming-openwakeword";
-  version = "1.10.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "rhasspy";
-    repo = "wyoming-openwakeword";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-5suYJ+Z6ofVAysoCdHi5b5K0JTYaqeFZ32Cm76wC5LU=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    setuptools
-  ];
-
-  pythonRelaxDeps = [
-    "wyoming"
-  ];
-
-  pythonRemoveDeps = [
-    "tflite-runtime-nightly"
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    tensorflow-bin
-    wyoming
-  ];
-
-  pythonImportsCheck = [
-    "wyoming_openwakeword"
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/rhasspy/wyoming-openwakeword/blob/v${version}/CHANGELOG.md";
-    description = "Open source voice assistant toolkit for many human languages";
-    homepage = "https://github.com/rhasspy/wyoming-openwakeword";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-    mainProgram = "wyoming-openwakeword";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24a72d1c2b9e..77792d894f1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16114,8 +16114,6 @@ with pkgs;
 
   phonemizer = with python3Packages; toPythonApplication phonemizer;
 
-  wyoming-openwakeword = callPackage ../tools/audio/wyoming/openwakeword.nix { };
-
   wyoming-piper = callPackage ../tools/audio/wyoming/piper.nix { };
 
   ### GAMES
