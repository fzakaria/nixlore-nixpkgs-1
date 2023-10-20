From: "Zach Mitchell" <zmitchell@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxext-rediraffe: init at 0.2.7
Date: Fri, 20 Oct 2023 01:43:39 +0000
Message-ID: <262182.patch.fa02af7d2c0a@nixpkgs.nixlore.dev>
In-Reply-To: <262182@nixpkgs.nixlore.dev>
References: <262182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262182/commits/fa02af7d2c0a8b7080f9f40e2b01f4573b28eb2b
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxext-rediraffe/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxext-rediraffe/default.nix

diff --git a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
new file mode 100644
index 000000000000..9528bbc814d8
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-rediraffe";
+  version = "0.2.7";
+
+  format = "wheel";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit version format;
+    dist = "py3";
+    python = "py3";
+    pname = "sphinxext_rediraffe";
+    hash = "sha256-nkMKUtRAOEf0/7Oo3W38NKn+Q1JTBRMfUu2Jl0Ol/Yw=";
+  };
+
+  propagatedBuildInputs = [
+    sphinx
+  ];
+
+  pythonImportsCheck = [
+    "sphinxext.rediraffe"
+  ];
+
+  meta = with lib; {
+    description = "Sphinx extension to redirect files";
+    homepage = "https://github.com/wpilibsuite/sphinxext-rediraffe";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zmitchell ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dd42931c495..1f73902ecce8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13094,6 +13094,8 @@ self: super: with self; {
 
   sphinx-book-theme = callPackage ../development/python-modules/sphinx-book-theme { };
 
+  sphinxext-rediraffe = callPackage ../development/python-modules/sphinxext-rediraffe { };
+
   sphinx-codeautolink = callPackage ../development/python-modules/sphinx-codeautolink { };
 
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };
