From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymee: init at 2.2.0
Date: Fri, 12 Jul 2024 20:54:48 +0000
Message-ID: <326655.patch.348bc2e4b54c@nixpkgs.nixlore.dev>
In-Reply-To: <326655@nixpkgs.nixlore.dev>
References: <326655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326655/commits/348bc2e4b54c2335d7bb7d67628c3f2d32275460
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymee/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymee/default.nix

diff --git a/pkgs/development/python-modules/pymee/default.nix b/pkgs/development/python-modules/pymee/default.nix
new file mode 100644
index 000000000000..7c07ff13e5fc
--- /dev/null
+++ b/pkgs/development/python-modules/pymee/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "pymee";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FreshlyBrewedCode";
+    repo = "pymee";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4XKd0lZ6RAsG2zXjKMUeST6cNcg+SjT371gxLIhxkAA=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [
+    aiohttp
+    websockets
+  ];
+
+  pythonImportsCheck = [ "pymee" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python library to interact with homee";
+    homepage = "https://github.com/FreshlyBrewedCode/pymee";
+    changelog = "https://github.com/FreshlyBrewedCode/pymee/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3e6066cf77d..eb415435849e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11547,6 +11547,8 @@ self: super: with self; {
 
   pymedio = callPackage ../development/python-modules/pymedio { };
 
+  pymee = callPackage ../development/python-modules/pymee { };
+
   pymeeus = callPackage ../development/python-modules/pymeeus { };
 
   pymelcloud = callPackage ../development/python-modules/pymelcloud { };
