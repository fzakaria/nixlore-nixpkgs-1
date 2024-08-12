From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python312Packages.pycountry-convert: init at 0.7.2
Date: Mon, 12 Aug 2024 21:35:22 +0000
Message-ID: <334241.patch.44e19a2f9294@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/44e19a2f92944bcc403a923b30fbd537b20e8c15
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pycountry-convert/default.nix             | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycountry-convert/default.nix

diff --git a/pkgs/development/python-modules/pycountry-convert/default.nix b/pkgs/development/python-modules/pycountry-convert/default.nix
new file mode 100644
index 000000000000..7dda05c909ad
--- /dev/null
+++ b/pkgs/development/python-modules/pycountry-convert/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pycountry,
+  repoze-lru,
+}:
+
+buildPythonPackage rec {
+  pname = "pycountry-convert";
+  version = "0.7.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-CV0xD3Rr8qXvcTs6gu6iiicmIoYiN2Wx576KXE+n6bk=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "pytest-runner" ""
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [
+    "pprintpp"
+    "pytest"
+    "pytest-cov"
+    "repoze-lru"
+    "pytest-mock"
+  ];
+
+  propagatedBuildInputs = [
+    pycountry
+    repoze-lru
+  ];
+
+  pythonImportsCheck = [ "pycountry_convert" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python conversion functions between ISO country codes, countries, and continents";
+    homepage = "https://github.com/jefftune/pycountry-convert";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 673d67b142aa..189b52c8c6f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11148,6 +11148,8 @@ self: super: with self; {
 
   pycountry = callPackage ../development/python-modules/pycountry { };
 
+  pycountry-convert = callPackage ../development/python-modules/pycountry-convert { };
+
   pycparser = callPackage ../development/python-modules/pycparser { };
 
   py-canary = callPackage ../development/python-modules/py-canary { };
