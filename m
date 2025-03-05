From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] protobuf: 29.3 -> 30.0
Date: Wed, 05 Mar 2025 07:11:15 +0000
Message-ID: <387201.patch.896199fee5bb@nixpkgs.nixlore.dev>
In-Reply-To: <387201@nixpkgs.nixlore.dev>
References: <387201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387201/commits/896199fee5bbec1df330d33e0a693fea94d495ea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v29.3...v30.0

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v30.0
---
 .../development/python-modules/protobuf/5.nix | 45 +++++++++++++++++++
 .../python-modules/protobuf/default.nix       | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  8 ++--
 4 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/python-modules/protobuf/5.nix
 delete mode 100644 pkgs/development/python-modules/protobuf/default.nix

diff --git a/pkgs/development/python-modules/protobuf/5.nix b/pkgs/development/python-modules/protobuf/5.nix
new file mode 100644
index 000000000000..c71acbec7717
--- /dev/null
+++ b/pkgs/development/python-modules/protobuf/5.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "protobuf";
+  version = "5.29.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Tx3815l7Me+PU+yCeB/0NKKL9x2RAt3eFNB2rc/HjJk=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedNativeBuildInputs = [
+    protobuf
+  ];
+
+  # the pypi source archive does not ship tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "google.protobuf"
+    "google.protobuf.compiler"
+    "google.protobuf.internal"
+    "google.protobuf.pyext"
+    "google.protobuf.testdata"
+    "google.protobuf.util"
+    "google._upb._message"
+  ];
+
+  meta = {
+    description = "Protocol Buffers are Google's data interchange format";
+    homepage = "https://developers.google.com/protocol-buffers/";
+    changelog = "https://github.com/protocolbuffers/protobuf/releases/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
deleted file mode 100644
index c71acbec7717..000000000000
--- a/pkgs/development/python-modules/protobuf/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  buildPythonPackage,
-  fetchPypi,
-  lib,
-  setuptools,
-  protobuf,
-}:
-
-buildPythonPackage rec {
-  pname = "protobuf";
-  version = "5.29.4";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Tx3815l7Me+PU+yCeB/0NKKL9x2RAt3eFNB2rc/HjJk=";
-  };
-
-  build-system = [ setuptools ];
-
-  propagatedNativeBuildInputs = [
-    protobuf
-  ];
-
-  # the pypi source archive does not ship tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "google.protobuf"
-    "google.protobuf.compiler"
-    "google.protobuf.internal"
-    "google.protobuf.pyext"
-    "google.protobuf.testdata"
-    "google.protobuf.util"
-    "google._upb._message"
-  ];
-
-  meta = {
-    description = "Protocol Buffers are Google's data interchange format";
-    homepage = "https://developers.google.com/protocol-buffers/";
-    changelog = "https://github.com/protocolbuffers/protobuf/releases/v${version}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ebb51e3d0d9..343a72649f7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10947,7 +10947,7 @@ with pkgs;
 
   prospector = callPackage ../development/tools/prospector { };
 
-  protobuf = protobuf_29;
+  protobuf = protobuf_30;
 
   inherit
     ({
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 191d895a32b4..7f5ef76dcc50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11391,7 +11391,7 @@ self: super: with self; {
   proto-plus = callPackage ../development/python-modules/proto-plus { };
 
   # If a protobuf upgrade causes many Python packages to fail, please pin it here to the previous version.
-  protobuf = protobuf5;
+  protobuf = protobuf6;
 
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
 
@@ -11401,13 +11401,13 @@ self: super: with self; {
   };
 
   # Protobuf 5.x
-  protobuf5 = callPackage ../development/python-modules/protobuf/default.nix {
-    inherit (pkgs.__splicedPackages) protobuf;
+  protobuf5 = callPackage ../development/python-modules/protobuf/5.nix {
+    protobuf = pkgs.__splicedPackages.protobuf_29;
   };
 
   # Protobuf 6.x
   protobuf6 = callPackage ../development/python-modules/protobuf/6.nix {
-    inherit (pkgs.__splicedPackages) protobuf_30;
+    inherit (pkgs.__splicedPackages) protobuf;
   };
 
   proton-client = callPackage ../development/python-modules/proton-client { };
