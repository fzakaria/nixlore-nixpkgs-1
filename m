From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aerosandbox: init at 4.2.5
Date: Sat, 13 Jul 2024 02:20:57 +0000
Message-ID: <326696.patch.9635ec4e5c03@nixpkgs.nixlore.dev>
In-Reply-To: <326696@nixpkgs.nixlore.dev>
References: <326696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326696/commits/9635ec4e5c03e666d7e99d0b9bc447a1e6c974fc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aerosandbox/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/aerosandbox/default.nix

diff --git a/pkgs/development/python-modules/aerosandbox/default.nix b/pkgs/development/python-modules/aerosandbox/default.nix
new file mode 100644
index 000000000000..f108219b6b08
--- /dev/null
+++ b/pkgs/development/python-modules/aerosandbox/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+  scipy,
+  pandas,
+  matplotlib,
+  seaborn,
+  tqdm,
+  sortedcontainers,
+  dill,
+  casadi,
+}:
+
+buildPythonPackage rec {
+  pname = "aerosandbox";
+  version = "4.2.5";
+  format = "wheel";
+
+  src = fetchPypi {
+    pname = "AeroSandbox";
+    inherit version format;
+
+    python = "py3";
+    dist = "py3";
+    hash = "sha256-9WxeXmcOZpKpNn8r6REudQlDRXavym52tvKajYJIfXA=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [
+    numpy
+    scipy
+    pandas
+    matplotlib
+    seaborn
+    tqdm
+    sortedcontainers
+    dill
+    casadi
+  ];
+
+  pythonImportsCheck = [ "aerosandbox" ];
+
+  meta = {
+    description = "Aircraft design optimization made fast through modern automatic differentiation";
+    homepage = "https://peterdsharpe.github.io/AeroSandbox";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 602d2fcb8acc..adbda63981c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -101,6 +101,8 @@ self: super: with self; {
 
   aeppl = callPackage ../development/python-modules/aeppl { };
 
+  aerosandbox = callPackage ../development/python-modules/aerosandbox { };
+
   aesara = callPackage ../development/python-modules/aesara { };
 
   aesedb = callPackage ../development/python-modules/aesedb { };
