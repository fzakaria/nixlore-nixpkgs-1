From: "nothingnesses" <18732253+nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] natto-py: init at version 1.0.1
Date: Sun, 08 Jun 2025 16:35:18 +0000
Message-ID: <415063.patch.d468b012124f@nixpkgs.nixlore.dev>
In-Reply-To: <415063@nixpkgs.nixlore.dev>
References: <415063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415063/commits/d468b012124f0e33f0930817a742d652a9be59a8
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/natto-py/default.nix       | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/natto-py/default.nix

diff --git a/pkgs/development/python-modules/natto-py/default.nix b/pkgs/development/python-modules/natto-py/default.nix
new file mode 100644
index 000000000000..abd3a2aa51b3
--- /dev/null
+++ b/pkgs/development/python-modules/natto-py/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cffi,
+  unittestCheckHook,
+  includeMecab ? true,
+  mecab,
+  pyyaml,
+}:
+let
+  version = "1.0.1";
+in
+buildPythonPackage {
+  inherit version;
+  pname = "natto-py";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "buruzaemon";
+    repo = "natto-py";
+    tag = version;
+    hash = "sha256-G7IYv5MNVfsTcTKQIMRAP9apTrMUo9+JnM3OWcV35X8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = lib.optionals includeMecab [ mecab ];
+
+  dependencies = [
+    cffi
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+    mecab
+    pyyaml
+  ];
+
+  preCheck = ''
+    export MECAB_PATH="${mecab}/lib/libmecab.so";
+    export MECAB_CHARSET="utf8";
+  '';
+
+  pythonImportsCheck = [ "natto" ];
+
+  meta = {
+    homepage = "https://github.com/buruzaemon/natto-py";
+    changelog = "https://raw.githubusercontent.com/buruzaemon/natto-py/refs/tags/${version}/CHANGELOG";
+    description = "natto-py combines the Python programming language with MeCab, the part-of-speech and morphological analyzer for the Japanese language.";
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 036e5dada01e..93047feac0ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10831,6 +10831,8 @@ self: super: with self; {
 
   natsort = callPackage ../development/python-modules/natsort { };
 
+  natto-py = callPackage ../development/python-modules/natto-py { };
+
   natural = callPackage ../development/python-modules/natural { };
 
   naturalsort = callPackage ../development/python-modules/naturalsort { };
