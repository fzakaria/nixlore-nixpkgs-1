From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.wapiti-arsenit: init at 28.2
Date: Thu, 01 May 2025 20:43:21 +0000
Message-ID: <403435.patch.41644fbcd5eb@nixpkgs.nixlore.dev>
In-Reply-To: <403435@nixpkgs.nixlore.dev>
References: <403435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403435/commits/41644fbcd5eb8f631854047ab3ad640275ecf002
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wapiti-arsenic/default.nix | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/wapiti-arsenic/default.nix

diff --git a/pkgs/development/python-modules/wapiti-arsenic/default.nix b/pkgs/development/python-modules/wapiti-arsenic/default.nix
new file mode 100644
index 000000000000..b0fb440cf612
--- /dev/null
+++ b/pkgs/development/python-modules/wapiti-arsenic/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  aiohttp,
+  attrs,
+  packaging,
+  structlog,
+}:
+
+buildPythonPackage rec {
+  pname = "wapiti-arsenic";
+  version = "28.2";
+  pyproject = true;
+
+  # Latest tag is not on GitHub
+  src = fetchPypi {
+    pname = "wapiti_arsenic";
+    inherit version;
+    hash = "sha256-QxjM0BsiHm/LPUuGLLPG6OUcr4YXBEpfJGTwKp1zTWQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry>=0.12" "poetry-core" \
+      --replace-fail "poetry.masonry" "poetry.core.masonry"
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "structlog"
+  ];
+
+  dependencies = [
+    aiohttp
+    attrs
+    packaging
+    structlog
+  ];
+
+  pythonImportsCheck = [ "wapiti_arsenic" ];
+
+  # No tests in the pypi archive
+  doCheck = false;
+
+  meta = {
+    description = "Asynchronous WebDriver client";
+    homepage = "https://github.com/wapiti-scanner/arsenic";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 464cfed57f71..00cf3394fdf2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18778,6 +18778,8 @@ self: super: with self; {
 
   wandb = callPackage ../development/python-modules/wandb { };
 
+  wapiti-arsenic = callPackage ../development/python-modules/wapiti-arsenic { };
+
   waqiasync = callPackage ../development/python-modules/waqiasync { };
 
   warble = callPackage ../development/python-modules/warble { };
