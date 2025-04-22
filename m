From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.june-analytics-python: init at unstable-2022-07-26
Date: Tue, 22 Apr 2025 11:25:15 +0000
Message-ID: <400817.patch.e9c1d0ace89d@nixpkgs.nixlore.dev>
In-Reply-To: <400817@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817/commits/e9c1d0ace89df813d55fb83fb659389f02790520
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../june-analytics-python/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/june-analytics-python/default.nix

diff --git a/pkgs/development/python-modules/june-analytics-python/default.nix b/pkgs/development/python-modules/june-analytics-python/default.nix
new file mode 100644
index 000000000000..11866121c9bb
--- /dev/null
+++ b/pkgs/development/python-modules/june-analytics-python/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dateutils,
+  requests,
+  monotonic,
+  backoff,
+  unittestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "june-analytics-python";
+  version = "unstable-2022-07-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "juneHQ";
+    repo = "analytics-python";
+    rev = "462b523a617fbadc016ace45e6eec5762a8ae45f";
+    hash = "sha256-9IcikYQW1Q3aAyjIZw6UltD6cYFE+tBK+/EMQpRGCoQ=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dateutils
+    requests
+    monotonic
+    backoff
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  unittestFlagsArray = [ "june" ];
+
+  pythonImportsCheck = [ "june" ];
+
+  meta = {
+    description = "Hassle-free way to integrate analytics into any python application";
+    homepage = "https://github.com/juneHQ/analytics-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3c50e4202c0..ebcfeff06115 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7165,6 +7165,8 @@ self: super: with self; {
 
   julius = callPackage ../development/python-modules/julius { };
 
+  june-analytics-python = callPackage ../development/python-modules/june-analytics-python { };
+
   junit-xml = callPackage ../development/python-modules/junit-xml { };
 
   junit2html = callPackage ../development/python-modules/junit2html { };
