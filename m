From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] wyoming-faster-whisper: move to by-name
Date: Wed, 11 Dec 2024 16:52:49 +0000
Message-ID: <364274.patch.a6c0c0ac092c@nixpkgs.nixlore.dev>
In-Reply-To: <364274@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274/commits/a6c0c0ac092cc67a9c967015a0504cb3065b6cfa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wy/wyoming-faster-whisper/package.nix     | 47 +++++++++++++++++++
 pkgs/tools/audio/wyoming/faster-whisper.nix   | 47 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/wy/wyoming-faster-whisper/package.nix
 delete mode 100644 pkgs/tools/audio/wyoming/faster-whisper.nix

diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
new file mode 100644
index 000000000000..745eb67313de
--- /dev/null
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "wyoming-faster-whisper";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "wyoming-faster-whisper";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ai28i+2/oWI2Y61x7U5an5MBHfuBaGy6qZZwZydS308=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "faster-whisper"
+    "wyoming"
+  ];
+
+  dependencies = with python3Packages; [
+    faster-whisper
+    wyoming
+  ];
+
+  pythonImportsCheck = [
+    "wyoming_faster_whisper"
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    changelog = "https://github.com/rhasspy/wyoming-faster-whisper/releases/tag/v${version}";
+    description = "Wyoming Server for Faster Whisper";
+    homepage = "https://github.com/rhasspy/wyoming-faster-whisper";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/tools/audio/wyoming/faster-whisper.nix b/pkgs/tools/audio/wyoming/faster-whisper.nix
deleted file mode 100644
index 745eb67313de..000000000000
--- a/pkgs/tools/audio/wyoming/faster-whisper.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "wyoming-faster-whisper";
-  version = "2.4.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "rhasspy";
-    repo = "wyoming-faster-whisper";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Ai28i+2/oWI2Y61x7U5an5MBHfuBaGy6qZZwZydS308=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  pythonRelaxDeps = [
-    "faster-whisper"
-    "wyoming"
-  ];
-
-  dependencies = with python3Packages; [
-    faster-whisper
-    wyoming
-  ];
-
-  pythonImportsCheck = [
-    "wyoming_faster_whisper"
-  ];
-
-  # no tests
-  doCheck = false;
-
-  meta = with lib; {
-    changelog = "https://github.com/rhasspy/wyoming-faster-whisper/releases/tag/v${version}";
-    description = "Wyoming Server for Faster Whisper";
-    homepage = "https://github.com/rhasspy/wyoming-faster-whisper";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 770d6c409fab..24a72d1c2b9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16114,8 +16114,6 @@ with pkgs;
 
   phonemizer = with python3Packages; toPythonApplication phonemizer;
 
-  wyoming-faster-whisper = callPackage ../tools/audio/wyoming/faster-whisper.nix { };
-
   wyoming-openwakeword = callPackage ../tools/audio/wyoming/openwakeword.nix { };
 
   wyoming-piper = callPackage ../tools/audio/wyoming/piper.nix { };
