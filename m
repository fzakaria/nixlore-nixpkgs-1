From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.stix2: init at 3.0.1
Date: Sun, 20 Oct 2024 18:37:02 +0000
Message-ID: <350078.patch.6c1a6cd67b6b@nixpkgs.nixlore.dev>
In-Reply-To: <350078@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078/commits/6c1a6cd67b6bfed87b64921584811e40c1370332
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stix2/default.nix          | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/stix2/default.nix

diff --git a/pkgs/development/python-modules/stix2/default.nix b/pkgs/development/python-modules/stix2/default.nix
new file mode 100644
index 000000000000..26622eea45b5
--- /dev/null
+++ b/pkgs/development/python-modules/stix2/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  haversine,
+  medallion,
+  pytz,
+  rapidfuzz,
+  requests,
+  simplejson,
+  stix2-patterns,
+  taxii2-client,
+}:
+
+buildPythonPackage rec {
+  pname = "stix2";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oasis-open";
+    repo = "cti-python-stix2";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1bILZUZgPOWmFWRu4p/fmgi4QPEE1lFQH9mxoWd/saI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pytz
+    requests
+    simplejson
+    stix2-patterns
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    haversine
+    medallion
+    rapidfuzz
+    taxii2-client
+  ];
+
+  disabledTests = [
+    # flaky tests
+    "test_graph_equivalence_with_filesystem_source"
+    "test_graph_similarity_with_filesystem_source"
+    "test_object_similarity_prop_scores"
+  ];
+
+  pythonImportsCheck = [ "stix2" ];
+
+  meta = with lib; {
+    description = "Produce and consume STIX 2 JSON content";
+    homepage = "https://stix2.readthedocs.io/en/latest/";
+    changelog = "https://github.com/oasis-open/cti-python-stix2/blob/v${version}/CHANGELOG";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ PapayaJackal ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c6f17b0ba1a..a482dda86745 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15109,6 +15109,8 @@ self: super: with self; {
 
   stim = callPackage ../development/python-modules/stim { };
 
+  stix2 = callPackage ../development/python-modules/stix2 { };
+
   stix2-patterns = callPackage ../development/python-modules/stix2-patterns { };
 
   stix2-validator = callPackage ../development/python-modules/stix2-validator { };
