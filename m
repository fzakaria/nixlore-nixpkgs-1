From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.flowlogs-reader: rename from flowlogs_reader
Date: Wed, 03 Jan 2024 22:11:41 +0000
Message-ID: <278585.patch.8e7eb637eb62@nixpkgs.nixlore.dev>
In-Reply-To: <278585@nixpkgs.nixlore.dev>
References: <278585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278585/commits/8e7eb637eb6256d59fdad70c3047bfc081e6a1a0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flowlogs-reader/default.nix               | 48 +++++++++++++++++++
 .../flowlogs_reader/default.nix               | 48 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 50 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/python-modules/flowlogs-reader/default.nix
 delete mode 100644 pkgs/development/python-modules/flowlogs_reader/default.nix

diff --git a/pkgs/development/python-modules/flowlogs-reader/default.nix b/pkgs/development/python-modules/flowlogs-reader/default.nix
new file mode 100644
index 000000000000..50bcdc78e14f
--- /dev/null
+++ b/pkgs/development/python-modules/flowlogs-reader/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, boto3
+, botocore
+, buildPythonPackage
+, fetchFromGitHub
+, parquet
+, pytestCheckHook
+, python-dateutil
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "flowlogs-reader";
+  version = "5.0.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "obsrvbl";
+    repo = pname;
+    # https://github.com/obsrvbl/flowlogs-reader/issues/57
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XHRibTSzFzWPz50elz+KdbCwTrd1DKfVMSg6UamNbzc=";
+  };
+
+  propagatedBuildInputs = [
+    botocore
+    boto3
+    parquet
+    python-dateutil
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "flowlogs_reader"
+  ];
+
+  meta = with lib; {
+    description = "Python library to make retrieving Amazon VPC Flow Logs from CloudWatch Logs a bit easier";
+    homepage = "https://github.com/obsrvbl/flowlogs-reader";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cransom ];
+  };
+}
diff --git a/pkgs/development/python-modules/flowlogs_reader/default.nix b/pkgs/development/python-modules/flowlogs_reader/default.nix
deleted file mode 100644
index 50bcdc78e14f..000000000000
--- a/pkgs/development/python-modules/flowlogs_reader/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, boto3
-, botocore
-, buildPythonPackage
-, fetchFromGitHub
-, parquet
-, pytestCheckHook
-, python-dateutil
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "flowlogs-reader";
-  version = "5.0.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "obsrvbl";
-    repo = pname;
-    # https://github.com/obsrvbl/flowlogs-reader/issues/57
-    rev = "refs/tags/v${version}";
-    hash = "sha256-XHRibTSzFzWPz50elz+KdbCwTrd1DKfVMSg6UamNbzc=";
-  };
-
-  propagatedBuildInputs = [
-    botocore
-    boto3
-    parquet
-    python-dateutil
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "flowlogs_reader"
-  ];
-
-  meta = with lib; {
-    description = "Python library to make retrieving Amazon VPC Flow Logs from CloudWatch Logs a bit easier";
-    homepage = "https://github.com/obsrvbl/flowlogs-reader";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ cransom ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e816cfe2a9a7..e74bc33436fe 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -156,6 +156,7 @@ mapAliases ({
   flask_sqlalchemy = flask-sqlalchemy; # added 2022-07-20
   flask_testing = flask-testing; # added 2022-04-25
   flask_wtf = flask-wtf; # added 2022-05-24
+  flowlogs_reader = flowlogs-reader; # added 2024-01-03
   FormEncode = formencode; # added 2023-02-19
   foundationdb51 = throw "foundationdb51 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
   foundationdb52 = throw "foundationdb52 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27cf855a52d5..c3ccb552bd14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4204,7 +4204,7 @@ self: super: with self; {
 
   flower = callPackage ../development/python-modules/flower { };
 
-  flowlogs_reader = callPackage ../development/python-modules/flowlogs_reader { };
+  flowlogs-reader = callPackage ../development/python-modules/flowlogs-reader { };
 
   fluent-logger = callPackage ../development/python-modules/fluent-logger { };
 
