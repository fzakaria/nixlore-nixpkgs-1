From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensearch-benchmark: init at 1.7.1
Date: Fri, 12 Jul 2024 10:11:27 +0000
Message-ID: <326521.patch.401a89cba972@nixpkgs.nixlore.dev>
In-Reply-To: <326521@nixpkgs.nixlore.dev>
References: <326521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326521/commits/401a89cba972cc37e75eb1a73ce3913084b090fb
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opensearch-benchmark/package.nix       | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/op/opensearch-benchmark/package.nix

diff --git a/pkgs/by-name/op/opensearch-benchmark/package.nix b/pkgs/by-name/op/opensearch-benchmark/package.nix
new file mode 100644
index 000000000000..ebb862b3f514
--- /dev/null
+++ b/pkgs/by-name/op/opensearch-benchmark/package.nix
@@ -0,0 +1,90 @@
+{ lib
+, python3
+, fetchPypi
+}:
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      opensearch-py = super.opensearch-py.overridePythonAttrs (oldAttrs: {
+        nativeCheckInputs = (oldAttrs.nativeCheckInputs or [ ]) ++ [
+          python.pkgs.events
+        ];
+        dependencies = (oldAttrs.dependencies or [ ]) ++ [
+          python.pkgs.events
+        ];
+      });
+      thespian = super.thespian.overridePythonAttrs (oldAttrs: rec {
+        pname = "thespian";
+        version = "3.10.6";
+        src = fetchPypi {
+          inherit pname version;
+          extension = "zip";
+          hash = "sha256-yYeoBCuiMD4iNx84pnNUWT3YHEwRuh66f2ZXQJKI1e0=";
+        };
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "opensearch-benchmark";
+  version = "1.7.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "opensearch_benchmark";
+    inherit version;
+    hash = "sha256-a5sNlekrLFo4MAxPNHmdFiaQXXx63O9ChhhAlIdoB3U=";
+  };
+
+  nativeBuildInputs = with python.pkgs;[
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = with python.pkgs;[
+    boto3
+    certifi
+    google-auth
+    google-resumable-media
+    h5py
+    ijson
+    jinja2
+    jsonschema
+    markupsafe
+    numpy
+    opensearch-py
+    opensearch-py.optional-dependencies.async
+    psutil
+    py-cpuinfo
+    tabulate
+    thespian
+    setuptools
+    wheel
+    yappi
+    zstandard
+  ];
+
+  passthru.optional-dependencies = with python.pkgs; {
+    develop = [
+      coverage
+      github3-py
+      pylint
+      pylint-quotes
+      pytest
+      pytest-asyncio
+      pytest-benchmark
+      tox
+      twine
+      ujson
+      wheel
+    ];
+  };
+
+  meta = {
+    description = "Macrobenchmarking framework for OpenSearch";
+    homepage = "https://pypi.org/project/opensearch-benchmark/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    mainProgram = "opensearch-benchmark";
+  };
+}
