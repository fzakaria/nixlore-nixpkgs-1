From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python312Packages.xxtea: init at 3.3.0
Date: Wed, 13 Nov 2024 00:59:54 +0000
Message-ID: <355563.patch.d984ae003276@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/d984ae003276a71334271a5852dd56ab70457f7f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xxtea/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/xxtea/default.nix

diff --git a/pkgs/development/python-modules/xxtea/default.nix b/pkgs/development/python-modules/xxtea/default.nix
new file mode 100644
index 000000000000..3a0e139e3840
--- /dev/null
+++ b/pkgs/development/python-modules/xxtea/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  nix-update-script,
+}:
+buildPythonPackage rec {
+  pname = "xxtea";
+  version = "3.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ifduyue";
+    repo = "xxtea";
+    rev = "v${version}";
+    hash = "sha256-pGiGvdHaTDPHJcuRU+2axhWpodDGNDGDmZeF0OnzMRg=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tests/test.py" ];
+
+  pythonImportsCheck = [ "xxtea" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "XXTEA implemented as a Python extension module";
+    homepage = "https://github.com/ifduyue/xxtea";
+    changelog = "https://github.com/ifduyue/xxtea/blob/master/CHANGELOG.rst";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e89690974aa..3ffb3f46b0c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17997,6 +17997,8 @@ self: super: with self; {
 
   xdxf2html = callPackage ../development/python-modules/xdxf2html { };
 
+  xxtea = callPackage ../development/python-modules/xxtea { };
+
   xyzservices = callPackage ../development/python-modules/xyzservices { };
 
   y-py = callPackage ../development/python-modules/y-py { };
