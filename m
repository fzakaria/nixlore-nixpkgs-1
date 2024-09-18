From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python312Packages.ckzg: init at 2.0.1
Date: Wed, 18 Sep 2024 08:02:00 +0000
Message-ID: <342749.patch.ce8c7f66e9e2@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/ce8c7f66e9e216c9d83889f11ef1429730dfecfc
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ckzg/default.nix           | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/ckzg/default.nix

diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
new file mode 100644
index 000000000000..18959f5b719a
--- /dev/null
+++ b/pkgs/development/python-modules/ckzg/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  clang,
+  buildPythonPackage,
+  python,
+  pythonOlder,
+  pyyaml,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ckzg";
+  version = "2.0.1";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "c-kzg-4844";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-mpDVuAghIPplopr/mij9LSEjbVEwmZw3Agyp2DNBbNI=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [ setuptools ];
+  nativeBuildInputs = [ clang ];
+
+  nativeCheckInputs = [ pyyaml ];
+  checkPhase = ''
+    runHook preCheck
+    cd bindings/python
+    ${python.interpreter} tests.py
+  '';
+
+  pythonImportsCheck = [ "ckzg" ];
+
+  meta = {
+    changelog = "https://github.com/ethereum/c-kzg-4844/releases/tag/v${version}";
+    description = "Minimal implementation of the Polynomial Commitments API for EIP-4844 and EIP-7594";
+    homepage = "https://github.com/ethereum/c-kzg-4844";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.FlorianFranzen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4eef3a4846c0..771aef8ac86f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2266,6 +2266,8 @@ self: super: with self; {
 
   ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
 
+  ckzg = callPackage ../development/python-modules/ckzg { };
+
   clarabel = callPackage ../development/python-modules/clarabel { };
 
   clarifai = callPackage ../development/python-modules/clarifai { };
