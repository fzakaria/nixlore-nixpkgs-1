From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] wyoming-piper: move to by-name
Date: Wed, 11 Dec 2024 16:52:51 +0000
Message-ID: <364274.patch.2fa61164c840@nixpkgs.nixlore.dev>
In-Reply-To: <364274@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274/commits/2fa61164c840b2e330cb7c39140f9ff312a13d85
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-piper/package.nix | 45 +++++++++++++++++++++++
 pkgs/tools/audio/wyoming/piper.nix        | 45 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/wy/wyoming-piper/package.nix
 delete mode 100644 pkgs/tools/audio/wyoming/piper.nix

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
new file mode 100644
index 000000000000..37118de9d98b
--- /dev/null
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "wyoming-piper";
+  version = "1.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "wyoming-piper";
+    tag = "v${version}";
+    hash = "sha256-HxLs2NH5muYzVfOtfLlV09BQ3waIfZKBCTiK/Tha6r4=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "wyoming"
+  ];
+
+  dependencies = with python3Packages; [
+    wyoming
+  ];
+
+  pythonImportsCheck = [
+    "wyoming_piper"
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    changelog = "https://github.com/rhasspy/wyoming-piper/blob/v${version}/CHANGELOG.md";
+    description = "Wyoming Server for Piper";
+    mainProgram = "wyoming-piper";
+    homepage = "https://github.com/rhasspy/wyoming-piper";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/tools/audio/wyoming/piper.nix b/pkgs/tools/audio/wyoming/piper.nix
deleted file mode 100644
index 37118de9d98b..000000000000
--- a/pkgs/tools/audio/wyoming/piper.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "wyoming-piper";
-  version = "1.5.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "rhasspy";
-    repo = "wyoming-piper";
-    tag = "v${version}";
-    hash = "sha256-HxLs2NH5muYzVfOtfLlV09BQ3waIfZKBCTiK/Tha6r4=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  pythonRelaxDeps = [
-    "wyoming"
-  ];
-
-  dependencies = with python3Packages; [
-    wyoming
-  ];
-
-  pythonImportsCheck = [
-    "wyoming_piper"
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    changelog = "https://github.com/rhasspy/wyoming-piper/blob/v${version}/CHANGELOG.md";
-    description = "Wyoming Server for Piper";
-    mainProgram = "wyoming-piper";
-    homepage = "https://github.com/rhasspy/wyoming-piper";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77792d894f1c..c563f2cb135f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16114,8 +16114,6 @@ with pkgs;
 
   phonemizer = with python3Packages; toPythonApplication phonemizer;
 
-  wyoming-piper = callPackage ../tools/audio/wyoming/piper.nix { };
-
   ### GAMES
 
   _2048-cli = _2048-cli-terminal;
