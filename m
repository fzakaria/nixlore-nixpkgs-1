From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python312Packages.pyblu: init at 0.4.0
Date: Mon, 12 Aug 2024 21:35:30 +0000
Message-ID: <334241.patch.285168dc7308@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/285168dc7308152d57add18caba681ec419bb0b3
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyblu/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyblu/default.nix

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
new file mode 100644
index 000000000000..14b6c1d10de6
--- /dev/null
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -0,0 +1,39 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  poetry-core,
+  xmltodict,
+}:
+
+buildPythonPackage rec {
+  pname = "pyblu";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qMbwrRD7ZUsHHOLF9yPvAxiTmJ8vJX1cyHX+4ONtsQ8=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    xmltodict
+  ];
+
+  pythonImportsCheck = [ "pyblu" ];
+
+  # no tests on PyPI, no tags on GitHub
+  # https://github.com/LouisChrist/pyblu/issues/19
+  doCheck = false;
+
+  meta = {
+    description = "BluOS API client";
+    homepage = "https://github.com/LouisChrist/pyblu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bb039f2e9f3..9999d60ef224 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11064,6 +11064,8 @@ self: super: with self; {
 
   pybloom-live = callPackage ../development/python-modules/pybloom-live { };
 
+  pyblu = callPackage ../development/python-modules/pyblu { };
+
   pybluez = callPackage ../development/python-modules/pybluez {
     inherit (pkgs) bluez;
   };
