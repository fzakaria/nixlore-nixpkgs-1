From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.lib4vex: init at 0.2.0
Date: Sun, 29 Dec 2024 17:17:26 +0000
Message-ID: <369188.patch.aa7b2df78dd9@nixpkgs.nixlore.dev>
In-Reply-To: <369188@nixpkgs.nixlore.dev>
References: <369188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369188/commits/aa7b2df78dd9613b7988dbdde593484ee0adeeb7
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lib4vex/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/lib4vex/default.nix

diff --git a/pkgs/development/python-modules/lib4vex/default.nix b/pkgs/development/python-modules/lib4vex/default.nix
new file mode 100644
index 000000000000..0eaa362bff7e
--- /dev/null
+++ b/pkgs/development/python-modules/lib4vex/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  csaf-tool,
+  lib4sbom,
+  packageurl-python,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "lib4vex";
+  version = "0.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "anthonyharrison";
+    repo = "lib4vex";
+    tag = "v${version}";
+    hash = "sha256-mR9ZpJDC2O04js3Kd/8qlg4Ds/jy2CmpTywRVYqmnQw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    csaf-tool
+    lib4sbom
+    packageurl-python
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "lib4vex" ];
+
+  meta = with lib; {
+    description = "Library to ingest and generate VEX documents";
+    homepage = "https://github.com/anthonyharrison/lib4vex";
+    changelog = "https://github.com/anthonyharrison/lib4vex/releases/tag/${src.tag}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ teatwig ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4f1c9e53ab6..dfb5f4b148d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7646,6 +7646,8 @@ self: super: with self; {
 
   lib4sbom = callPackage ../development/python-modules/lib4sbom { };
 
+  lib4vex = callPackage ../development/python-modules/lib4vex { };
+
   libagent = callPackage ../development/python-modules/libagent { };
 
   libais = callPackage ../development/python-modules/libais { };
