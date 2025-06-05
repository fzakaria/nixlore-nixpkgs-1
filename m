From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.robotframework-assertion-engine: init at 3.0.3
Date: Thu, 05 Jun 2025 15:17:17 +0000
Message-ID: <414258.patch.e828e154e165@nixpkgs.nixlore.dev>
In-Reply-To: <414258@nixpkgs.nixlore.dev>
References: <414258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414258/commits/e828e154e1654be1cdc05bdaf48be02421372ea2
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a required dependency for
python3Packages.robotframework-databaselibrary.
---
 .../default.nix                               | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/robotframework-assertion-engine/default.nix

diff --git a/pkgs/development/python-modules/robotframework-assertion-engine/default.nix b/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
new file mode 100644
index 000000000000..e2cbd708d515
--- /dev/null
+++ b/pkgs/development/python-modules/robotframework-assertion-engine/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  robotframework,
+  robotframework-pythonlibcore,
+}:
+
+buildPythonPackage rec {
+  pname = "robotframework-assertion-engine";
+  version = "3.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "robotframework_assertion_engine";
+    inherit version;
+    hash = "sha256-HGCNTGnZZSCYah3cbe8Px/foSVIPHmiCpjO1HbuY/Yg=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    robotframework
+    robotframework-pythonlibcore
+  ];
+
+  pythonImportsCheck = [
+    "assertionengine"
+  ];
+
+  meta = {
+    description = "Generic way to create meaningful and easy to use assertions for the Robot Framework libraries";
+    homepage = "https://pypi.org/project/robotframework-assertion-engine/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index faf0040093ef..a15e707df3ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15398,6 +15398,10 @@ self: super: with self; {
 
   robotframework = callPackage ../development/python-modules/robotframework { };
 
+  robotframework-assertion-engine =
+    callPackage ../development/python-modules/robotframework-assertion-engine
+      { };
+
   robotframework-databaselibrary =
     callPackage ../development/python-modules/robotframework-databaselibrary
       { };
