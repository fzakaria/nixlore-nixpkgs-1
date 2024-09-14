From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.stix2-validator: init at 3.2.0
Date: Sat, 14 Sep 2024 15:01:07 +0000
Message-ID: <341858.patch.eb2bb25eba2b@nixpkgs.nixlore.dev>
In-Reply-To: <341858@nixpkgs.nixlore.dev>
References: <341858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341858/commits/eb2bb25eba2b443a8f99a8bcf32df4763416fc68
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validator for STIX 2.0 JSON normative requirements and best practices

https://github.com/oasis-open/cti-stix-validator/
---
 .../stix2-validator/default.nix               | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/stix2-validator/default.nix

diff --git a/pkgs/development/python-modules/stix2-validator/default.nix b/pkgs/development/python-modules/stix2-validator/default.nix
new file mode 100644
index 000000000000..105e11713d0e
--- /dev/null
+++ b/pkgs/development/python-modules/stix2-validator/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  colorama,
+  cpe,
+  fetchFromGitHub,
+  jsonschema,
+  python-dateutil,
+  pythonOlder,
+  requests,
+  setuptools,
+  simplejson,
+  stix2-patterns,
+}:
+
+buildPythonPackage rec {
+  pname = "stix2-validator";
+  version = "3.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "oasis-open";
+    repo = "cti-stix-validator";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OI1SXILyCRGl1ZsoyYDl+/RsBhTP24eqECtW3uazS2k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colorama
+    cpe
+    jsonschema
+    python-dateutil
+    requests
+    simplejson
+    stix2-patterns
+  ];
+
+  # Tests need more work
+  # Exception: Could not deserialize ATN with version  (expected 4).
+  doCheck = false;
+
+  # nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Validator for STIX 2.0 JSON normative requirements and best practices";
+    homepage = "https://github.com/oasis-open/cti-stix-validator/";
+    changelog = "https://github.com/oasis-open/cti-stix-validator/blob/${src.rev}/CHANGELOG";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7804f8a525b..51186052915d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14894,6 +14894,8 @@ self: super: with self; {
 
   stix2-patterns = callPackage ../development/python-modules/stix2-patterns { };
 
+  stix2-validator = callPackage ../development/python-modules/stix2-validator { };
+
   stm32loader = callPackage ../development/python-modules/stm32loader { };
 
   stone = callPackage ../development/python-modules/stone { };
