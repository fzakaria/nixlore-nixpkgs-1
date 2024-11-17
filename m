From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.curated-tokenizers: init at 0.0.8
Date: Sun, 17 Nov 2024 13:05:08 +0000
Message-ID: <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
In-Reply-To: <356705@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705/commits/648c8933d33ac726ba65e744ee69deb4e6c0eabc
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../curated-tokenizers/default.nix            | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/curated-tokenizers/default.nix

diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
new file mode 100644
index 000000000000..77f4a77f906b
--- /dev/null
+++ b/pkgs/development/python-modules/curated-tokenizers/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  setuptools,
+  regex,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "curated-tokenizers";
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "explosion";
+    repo = "curated-tokenizers";
+    tag = "v${version}";
+    hash = "sha256-P8kpPnaU3el7sc/vUn4waQN+JV7F9b49i6BtC4BFfIg=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [
+    regex
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Explicitly set the path to avoid running vendored
+  # sentencepiece tests.
+  pytestFlagsArray = [ "tests" ];
+
+  preCheck = ''
+    # avoid local paths, relative imports wont resolve correctly
+    mv curated_tokenizers/tests tests
+    rm -r curated_tokenizers
+  '';
+
+  pythonImportsCheck = [ "curated_tokenizers" ];
+
+  meta = with lib; {
+    description = "Lightweight piece tokenization library";
+    homepage = "https://github.com/explosion/curated-tokenizers";
+    changelog = "https://github.com/explosion/curated-tokenizers/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ danieldk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfc7dbd61102..585511d44bf1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2791,6 +2791,8 @@ self: super: with self; {
 
   cu2qu = callPackage ../development/python-modules/cu2qu { };
 
+  curated-tokenizers = callPackage ../development/python-modules/curated-tokenizers { };
+
   customtkinter = callPackage ../development/python-modules/customtkinter { };
 
   cucumber-tag-expressions = callPackage ../development/python-modules/cucumber-tag-expressions { };
