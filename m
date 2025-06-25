From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-speech-features: init at 0.6.1
Date: Wed, 25 Jun 2025 22:07:20 +0000
Message-ID: <420057.patch.fe287f727c45@nixpkgs.nixlore.dev>
In-Reply-To: <420057@nixpkgs.nixlore.dev>
References: <420057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420057/commits/fe287f727c45e32c6f3ff23113b3d0c37c063d51
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-speech-features/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-speech-features/default.nix

diff --git a/pkgs/development/python-modules/python-speech-features/default.nix b/pkgs/development/python-modules/python-speech-features/default.nix
new file mode 100644
index 000000000000..a24c4720ab84
--- /dev/null
+++ b/pkgs/development/python-modules/python-speech-features/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  scipy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "python-speech-features";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jameslyons";
+    repo = "python_speech_features";
+    rev = version;
+    hash = "sha256-IAQujxQ5hOXFNOIEhWsGOTeWqxyBmqL5HSVD4KYEn3U=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  nativeBuildInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "python_speech_features"
+  ];
+
+  meta = {
+    description = "Common speech features for ASR including MFCCs and filterbank energies";
+    homepage = "https://github.com/jameslyons/python_speech_features";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68a80e0a1055..ddcfc73c28e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14592,6 +14592,8 @@ self: super: with self; {
 
   python-songpal = callPackage ../development/python-modules/python-songpal { };
 
+  python-speech-features = callPackage ../development/python-modules/python-speech-features { };
+
   python-sql = callPackage ../development/python-modules/python-sql { };
 
   python-status = callPackage ../development/python-modules/python-status { };
