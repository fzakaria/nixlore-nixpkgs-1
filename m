From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinyarray: init at 1.2.4
Date: Wed, 24 Jul 2024 04:41:17 +0000
Message-ID: <329575.patch.48efc1ab85f3@nixpkgs.nixlore.dev>
In-Reply-To: <329575@nixpkgs.nixlore.dev>
References: <329575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329575/commits/48efc1ab85f324a578a9c0648476220b1cae80da
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tinyarray/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/tinyarray/default.nix

diff --git a/pkgs/development/python-modules/tinyarray/default.nix b/pkgs/development/python-modules/tinyarray/default.nix
new file mode 100644
index 000000000000..53f8ce625cbc
--- /dev/null
+++ b/pkgs/development/python-modules/tinyarray/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  numpy,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "tinyarray";
+  version = "1.2.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7NNCj9iki2H8XwpBPt4D4n2zod1T/NSeJKNtEaiimro=";
+  };
+
+  build-system = [
+    numpy
+    setuptools
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "tinyarray" ];
+
+  meta = {
+    description = "Arrays of numbers for Python, optimized for small sizes";
+    homepage = "https://gitlab.kwant-project.org/kwant/tinyarray";
+    changelog = "https://gitlab.kwant-project.org/kwant/tinyarray/-/tags/v${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ urandom ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eac120668263..971b51a58bbe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15761,6 +15761,8 @@ self: super: with self; {
 
   tiny-proxy = callPackage ../development/python-modules/tiny-proxy { };
 
+  tinyarray = callPackage ../development/python-modules/tinyarray {};
+
   tinycss2 = callPackage ../development/python-modules/tinycss2 { };
 
   tinycss = callPackage ../development/python-modules/tinycss { };
