From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.simplification: init at 0.7.12
Date: Thu, 25 Jul 2024 15:29:40 +0000
Message-ID: <329928.patch.74c69266e466@nixpkgs.nixlore.dev>
In-Reply-To: <329928@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928/commits/74c69266e466c100636535b677defe9063c30d9e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simplify fix

style fix

simplification description & import check

list

add missing changelog
---
 .../python-modules/simplification/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/simplification/default.nix

diff --git a/pkgs/development/python-modules/simplification/default.nix b/pkgs/development/python-modules/simplification/default.nix
new file mode 100644
index 000000000000..3c7310e2e6fe
--- /dev/null
+++ b/pkgs/development/python-modules/simplification/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  numpy,
+  cython,
+  rdp,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "simplification";
+  version = "0.7.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "urschrei";
+    repo = "simplification";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-DgPzcpg6x7kkNfOGypbdVys5iYMyLlf+SjOE1Mr7A+A=";
+  };
+
+  prePatch = ''
+    cp ${rdp}/{include/header.h,lib/librdp.so} src/simplification
+  '';
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    numpy
+    cython
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportCheck = [ "simplification" ];
+
+  meta = {
+    description = "Very fast Python line simplification using either the RDP or Visvalingam-Whyatt algorithm implemented in Rust";
+    changelog = "https://github.com/urschrei/simplification/releases/tag/v${version}";
+    homepage = "https://github.com/urschrei/simplification";
+    license = lib.licenses.blueOak100;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 739499eae8ec..7719008c587c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14735,6 +14735,8 @@ self: super: with self; {
 
   simple-websocket-server = callPackage ../development/python-modules/simple-websocket-server { };
 
+  simplification = callPackage ../development/python-modules/simplification { };
+
   simplisafe-python = callPackage ../development/python-modules/simplisafe-python { };
 
   simpful = callPackage ../development/python-modules/simpful { };
