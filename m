From: "Anugrah" <pnanugrah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.presenterm-export: init at 0.2.5
Date: Fri, 29 Nov 2024 22:06:28 +0000
Message-ID: <360243.patch.b53a62acf6de@nixpkgs.nixlore.dev>
In-Reply-To: <360243@nixpkgs.nixlore.dev>
References: <360243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360243/commits/b53a62acf6dec359748c6bdcfb11c57efa44a898
X-GitHub-Login: anugrahn1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../presenterm-export/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/presenterm-export/default.nix

diff --git a/pkgs/development/python-modules/presenterm-export/default.nix b/pkgs/development/python-modules/presenterm-export/default.nix
new file mode 100644
index 000000000000..f716a6cc419a
--- /dev/null
+++ b/pkgs/development/python-modules/presenterm-export/default.nix
@@ -0,0 +1,37 @@
+{
+  python3Packages,
+  python312Packages,
+  fetchPypi,
+  lib,
+}:
+
+python3Packages.buildPythonPackage rec {
+  format = "pyproject";
+  pname = "presenterm_export";
+  version = "0.2.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jof/0phASV/0bE0wNaio9PVCfIgm30EWzlLWxPMw8Rs=";
+  };
+
+  pythonRelaxDeps = [
+    "ansi2html"
+    "libtmux"
+  ];
+
+  propagatedBuildInputs = with python312Packages; [
+    setuptools
+    ansi2html
+    libtmux
+    weasyprint
+    dataclass-wizard
+  ];
+
+  meta = {
+    description = "PDF exporter for presenterm presentations";
+    homepage = "https://github.com/mfontanini/presenterm-export";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.anugrahn1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64e349ca071f..5b31d1bdcf8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10133,6 +10133,8 @@ self: super: with self; {
 
   pkg-about = callPackage ../development/python-modules/pkg-about { };
 
+  presenterm-export = callPackage ../development/python-modules/presenterm-export { };
+
   micloud = callPackage ../development/python-modules/micloud { };
 
   mqtt2influxdb = callPackage ../development/python-modules/mqtt2influxdb { };
