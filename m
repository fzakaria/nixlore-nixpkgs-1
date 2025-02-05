From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 88/96] python313Packages.pyezvizapi: init at 1.0.0.9
Date: Wed, 05 Feb 2025 19:52:07 +0000
Message-ID: <379685.patch.616ac9df3634@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/616ac9df36340e9936455ba2bf67df1fa0016d2a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyezvizapi/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyezvizapi/default.nix

diff --git a/pkgs/development/python-modules/pyezvizapi/default.nix b/pkgs/development/python-modules/pyezvizapi/default.nix
new file mode 100644
index 000000000000..16e19ddb27c4
--- /dev/null
+++ b/pkgs/development/python-modules/pyezvizapi/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  paho-mqtt,
+  pandas,
+  pycryptodome,
+  pythonOlder,
+  requests,
+  setuptools,
+  xmltodict,
+}:
+
+buildPythonPackage rec {
+  pname = "pyezviz";
+  version = "1.0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RenierM26";
+    repo = "pyEzvizApi";
+    tag = version;
+    hash = "sha256-iqTNkfecBrxJ3BwACbMmcHqequ6IUzjL550ip+jNIrs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    paho-mqtt
+    pandas
+    pycryptodome
+    requests
+    xmltodict
+  ];
+
+  pythonImportsCheck = [ "pyezvizapi" ];
+
+  # test_cam_rtsp.py is not actually a unit test
+  doCheck = false;
+
+  meta = {
+    description = "Python interface for for Ezviz cameras";
+    homepage = "https://github.com/RenierM26/pyEzvizApi";
+    changelog = "https://github.com/RenierM26/pyEzvizApi/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+    mainProgram = "pyezviz";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2620cff4a2a..77f785dbc475 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11845,6 +11845,8 @@ self: super: with self; {
 
   pyezviz = callPackage ../development/python-modules/pyezviz { };
 
+  pyezvizapi = callPackage ../development/python-modules/pyezvizapi { };
+
   pyface = callPackage ../development/python-modules/pyface { };
 
   pyfaidx = callPackage ../development/python-modules/pyfaidx { };
