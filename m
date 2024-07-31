From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.fastlite: 0.0.7
Date: Wed, 31 Jul 2024 22:30:12 +0000
Message-ID: <331387.patch.211f3b926830@nixpkgs.nixlore.dev>
In-Reply-To: <331387@nixpkgs.nixlore.dev>
References: <331387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331387/commits/211f3b9268301ff731ee33aed8010c05aecd58b8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastlite

fastlite
---
 .../python-modules/fastlite/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastlite/default.nix

diff --git a/pkgs/development/python-modules/fastlite/default.nix b/pkgs/development/python-modules/fastlite/default.nix
new file mode 100644
index 000000000000..6776dae00bb0
--- /dev/null
+++ b/pkgs/development/python-modules/fastlite/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  fastcore,
+  sqlite-minutils,
+}:
+
+buildPythonPackage rec {
+  pname = "fastlite";
+  version = "0.0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fastlite";
+    rev = "refs/tags/${version}";
+    hash = "sha256-g8A265F3aGKtc6iiWtQ7Y2192w5JXf5YG3jH3BYlMUI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    fastcore
+    sqlite-minutils
+  ];
+
+  pythonImportsCheck = [ "fastlite" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Bit of extra usability for sqlite";
+    homepage = "https://github.com/AnswerDotAI/fastlite";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb16e97f07cf..3f8f9d4b8ba7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4233,6 +4233,8 @@ self: super: with self; {
 
   fastjsonschema = callPackage ../development/python-modules/fastjsonschema { };
 
+  fastlite = callPackage ../development/python-modules/fastlite { };
+
   fastnlo-toolkit = toPythonModule (pkgs.fastnlo-toolkit.override {
     withPython = true;
     inherit (self) python;
