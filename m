From: "xyven1" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pymonocypher: init at 4.0.2.2
Date: Sun, 12 May 2024 01:23:46 +0000
Message-ID: <310975.patch.89fe8b17966e@nixpkgs.nixlore.dev>
In-Reply-To: <310975@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975/commits/89fe8b17966e11ddff2a5aa96bdb9097a3cff3ed
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymonocypher/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymonocypher/default.nix

diff --git a/pkgs/development/python-modules/pymonocypher/default.nix b/pkgs/development/python-modules/pymonocypher/default.nix
new file mode 100644
index 000000000000..d5a647921d2a
--- /dev/null
+++ b/pkgs/development/python-modules/pymonocypher/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools-scm,
+  pytestCheckHook,
+  cython,
+  numpy,
+}:
+buildPythonPackage rec {
+  pname = "pymonocypher";
+  version = "4.0.2.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-wCP+SUnnbPqnl+MMNoLZudGSPbGNL9zr2nU/Wpe3yo4=";
+  };
+
+  build-system = [
+    cython
+    setuptools-scm
+  ];
+
+  dependencies = [ numpy ];
+
+  doCheck = true;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python bindings for Monocypher crypto library";
+    homepage = "https://github.com/jetperch/pymonocypher";
+    license = with lib.licenses; [
+      cc0
+      bsd2
+    ];
+    maintainers = with lib.maintainers; [ xyven1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e50e9c3ed91..e93d2c3c892b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13049,6 +13049,8 @@ self: super: with self; {
 
   pymongo-inmemory = callPackage ../development/python-modules/pymongo-inmemory { };
 
+  pymonocypher = callPackage ../development/python-modules/pymonocypher { };
+
   pymoo = callPackage ../development/python-modules/pymoo { };
 
   pymorphy2 = callPackage ../development/python-modules/pymorphy2 { };
