From: "K4rlosReyes" <carlosreyesml18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.metaflow: init at 2.13.9
Date: Mon, 10 Feb 2025 11:39:19 +0000
Message-ID: <380873.patch.cab22b674f9b@nixpkgs.nixlore.dev>
In-Reply-To: <380873@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873/commits/cab22b674f9b958fb9b636adc662e457d0c98445
X-GitHub-Login: K4rlosReyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/metaflow/default.nix       | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/metaflow/default.nix

diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
new file mode 100644
index 000000000000..6e356c81b47d
--- /dev/null
+++ b/pkgs/development/python-modules/metaflow/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  boto3,
+  requests,
+  setuptools,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "metaflow";
+  version = "2.13.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Netflix";
+    repo = "metaflow";
+    tag = version;
+    hash = "sha256-f/cWZl59i1PRqNqLV5LtcZoDKdovdCKoQJNxzXKczgs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    boto3
+    requests
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    export HOME="$TMPDIR"
+    export USER="metaflow-test-user"
+
+    pushd test/core
+    ${python.interpreter} run_tests.py --num-parallel $NIX_BUILD_CORES \
+      --tests FlowOptionsTest,BasicLogTest
+    popd
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "metaflow" ];
+
+  meta = {
+    description = "Open Source AI/ML Platform";
+    homepage = "https://metaflow.org/";
+    changelog = "https://github.com/Netflix/metaflow/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kr7x ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac494ea9806f..042bdddeddf3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8199,6 +8199,8 @@ self: super: with self; {
 
   messagebird = callPackage ../development/python-modules/messagebird { };
 
+  metaflow = callPackage ../development/python-modules/metaflow { };
+
   metakernel = callPackage ../development/python-modules/metakernel { };
 
   metar = callPackage ../development/python-modules/metar { };
