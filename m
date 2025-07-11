From: "jokatzke" <jokatzke@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.datasketch: init at 1.9.0
Date: Fri, 11 Jul 2025 13:17:08 +0000
Message-ID: <424318.patch.71d4115e5e0e@nixpkgs.nixlore.dev>
In-Reply-To: <424318@nixpkgs.nixlore.dev>
References: <424318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424318/commits/71d4115e5e0ec1a4a49c5a39138edf97b1ba27fc
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datasketch/default.nix     | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/datasketch/default.nix

diff --git a/pkgs/development/python-modules/datasketch/default.nix b/pkgs/development/python-modules/datasketch/default.nix
new file mode 100644
index 000000000000..8d2ff1f78571
--- /dev/null
+++ b/pkgs/development/python-modules/datasketch/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build
+  hatchling,
+  # runtime
+  cassandra-driver,
+  motor,
+  numpy,
+  pybloomfilter3,
+  redis,
+  scipy,
+  # check
+  pytestCheckHook,
+  aiounittest,
+  mock,
+  pymongo,
+  pytest-asyncio,
+  pytest-rerunfailures,
+
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datasketch";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ekzhu";
+    repo = "datasketch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ijBkbY6OioK5RP8zAeCnwlbrwE0OHa4tbEnCOabLTqs=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "--cov-report=xml" ""
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  optional-dependencies = rec {
+    cassandra = [ cassandra-driver ];
+    redis = [ redis ];
+    experimental_aio = [
+      motor
+      aiounittest
+    ];
+    bloom = [ pybloomfilter3 ];
+    all = cassandra ++ redis ++ experimental_aio ++ bloom;
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    cassandra-driver
+    mock
+    motor
+    redis
+    pybloomfilter3
+    pymongo
+    pytest-rerunfailures
+    pytest-asyncio
+  ];
+
+  disabledTestPaths = [
+    # these tests import mockredis, which has been abandoned for many years
+    "test/test_lsh.py"
+    "test/test_lshensemble.py"
+  ];
+  disabledTests = [
+    # flaky
+    "test_soft_remove_and_pop_and_clean"
+  ];
+
+  meta = {
+    changelog = "https://github.com/ekzhu/datasketch/releases/tag/v${finalAttrs.version}";
+    description = "MinHash, LSH, LSH Forest, Weighted MinHash, HyperLogLog, HyperLogLog++, LSH Ensemble and HNSW";
+    homepage = "https://ekzhu.com/datasketch/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jokatzke ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ed7c0724307..d5c74b19602a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3605,6 +3605,8 @@ self: super: with self; {
 
   datashaper = callPackage ../development/python-modules/datashaper { };
 
+  datasketch = callPackage ../development/python-modules/datasketch { };
+
   datauri = callPackage ../development/python-modules/datauri { };
 
   datefinder = callPackage ../development/python-modules/datefinder { };
