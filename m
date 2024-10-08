From: "Connor Glosser" <49202382+rayhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.biothings-client: init at 0.3.1
Date: Tue, 08 Oct 2024 16:23:15 +0000
Message-ID: <347311.patch.db55be6e21e0@nixpkgs.nixlore.dev>
In-Reply-To: <347311@nixpkgs.nixlore.dev>
References: <347311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347311/commits/db55be6e21e0287d3b3f90073a4d29e1c172bf15
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intended for use with mygene library

(cherry picked from commit 0667d782323fcfb5bcf8add4f81c35a73810e61e)
---
 .../biothings-client/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/biothings-client/default.nix

diff --git a/pkgs/development/python-modules/biothings-client/default.nix b/pkgs/development/python-modules/biothings-client/default.nix
new file mode 100644
index 000000000000..67334498240c
--- /dev/null
+++ b/pkgs/development/python-modules/biothings-client/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  requests,
+}:
+buildPythonPackage rec {
+  pname = "biothings-client";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "biothings";
+    repo = "biothings_client.py";
+    rev = "v${version}";
+    hash = "sha256-rCpzBX2H+7R8ulnJgtVlBA45ASa4DaY5jQ1bO2+bAC8=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [ requests ];
+  pythonImportsCheck = [ "biothings_client" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [
+    # All other tests make network requests to exercise the API
+    "tests/gene.py::TestGeneClient::test_http"
+    "tests/test.py::TestBiothingsClient::test_generate_settings_from_url"
+    "tests/variant.py::TestVariantClient::test_format_hgvs"
+  ];
+
+  meta = {
+    changelog = "https://github.com/biothings/biothings_client.py/blob/v${version}/CHANGES.txt";
+    description = "Wrapper to access Biothings.api-based backend services";
+    homepage = "https://github.com/biothings/biothings_client.py";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rayhem ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ba7d0a8059f..af35a0f902c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1551,6 +1551,8 @@ self: super: with self; {
 
   biopython = callPackage ../development/python-modules/biopython { };
 
+  biothings-client = callPackage ../development/python-modules/biothings-client { };
+
   biplist = callPackage ../development/python-modules/biplist { };
 
   bip-utils = callPackage ../development/python-modules/bip-utils { };
