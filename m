From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sbom2dot: init at 0.3.1
Date: Fri, 31 Jan 2025 08:41:30 +0000
Message-ID: <378227.patch.d7268355b49c@nixpkgs.nixlore.dev>
In-Reply-To: <378227@nixpkgs.nixlore.dev>
References: <378227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378227/commits/d7268355b49caae12b2f9d5fabeb5161f57530a0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom2dot/package.nix          |  7 ++++
 .../python-modules/sbom2dot/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbom2dot/package.nix
 create mode 100644 pkgs/development/python-modules/sbom2dot/default.nix

diff --git a/pkgs/by-name/sb/sbom2dot/package.nix b/pkgs/by-name/sb/sbom2dot/package.nix
new file mode 100644
index 000000000000..f7f95abe2661
--- /dev/null
+++ b/pkgs/by-name/sb/sbom2dot/package.nix
@@ -0,0 +1,7 @@
+{
+  python3Packages,
+}:
+
+(python3Packages.toPythonApplication python3Packages.sbom2dot).overrideAttrs (previousAttrs: {
+  meta.mainProgram = "sbom2dot";
+})
diff --git a/pkgs/development/python-modules/sbom2dot/default.nix b/pkgs/development/python-modules/sbom2dot/default.nix
new file mode 100644
index 000000000000..e03d3801b0c0
--- /dev/null
+++ b/pkgs/development/python-modules/sbom2dot/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  lib4sbom,
+}:
+
+buildPythonPackage rec {
+  pname = "sbom2dot";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "anthonyharrison";
+    repo = "sbom2dot";
+    tag = "v${version}";
+    hash = "sha256-xrphhTbIyqe0CqQOpJSyzTWbGYFFOKdyWJTTAlURkoo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    lib4sbom
+  ];
+
+  pythonImportsCheck = [
+    "sbom2dot"
+  ];
+
+  meta = {
+    changelog = "https://github.com/anthonyharrison/sbom2dot/releases/tag/v${version}";
+    description = "Create a dependency graph of the components within a SBOM";
+    homepage = "https://github.com/anthonyharrison/sbom2dot";
+    license = lib.licenses.asl20;
+    mainProgram = "sbom2dot";
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46c83ff0a9c5..7cc8a2af2cf2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14510,6 +14510,8 @@ self: super: with self; {
 
   sasmodels = callPackage ../development/python-modules/sasmodels { };
 
+  sbom2dot = callPackage ../development/python-modules/sbom2dot { };
+
   scalene = callPackage ../development/python-modules/scalene { };
 
   scales = callPackage ../development/python-modules/scales { };
