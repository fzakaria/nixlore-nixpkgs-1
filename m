From: "Chris" <chris@echoz.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.metaflow: init at 2.13.7
Date: Wed, 18 Dec 2024 17:47:49 +0000
Message-ID: <366237.patch.d9759cfd78a0@nixpkgs.nixlore.dev>
In-Reply-To: <366237@nixpkgs.nixlore.dev>
References: <366237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366237/commits/d9759cfd78a02b40eb010c20d4b0664fd01359ff
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/metaflow/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/metaflow/default.nix

diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
new file mode 100644
index 000000000000..3567de143907
--- /dev/null
+++ b/pkgs/development/python-modules/metaflow/default.nix
@@ -0,0 +1,50 @@
+{
+  boto3,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pip,
+  pythonOlder,
+  requests,
+  setuptools,
+  twine,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "metaflow";
+  version = "2.13.7";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "Netflix";
+    repo = "metaflow";
+    rev = "refs/tags/${version}";
+    hash = "sha256-dRWhi13wCq+64nShzwnYbpogC7nAtHps1FB5QU1JnTM=";
+  };
+
+  dependencies = [
+    boto3
+    requests
+  ];
+
+  build-system = [
+    pip
+    setuptools
+    wheel
+    twine
+  ];
+
+  # Uses tox which tries to install dependencies with pip
+  doCheck = false;
+
+  pythonImportsCheck = [ "metaflow" ];
+
+  meta = {
+    description = "Open Source AI/ML Platform";
+    homepage = "https://metaflow.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Echoz ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54ea65a96643..f7aa7960ded8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8134,6 +8134,8 @@ self: super: with self; {
 
   messagebird = callPackage ../development/python-modules/messagebird { };
 
+  metaflow = callPackage ../development/python-modules/metaflow { };
+
   metakernel = callPackage ../development/python-modules/metakernel { };
 
   metar = callPackage ../development/python-modules/metar { };
