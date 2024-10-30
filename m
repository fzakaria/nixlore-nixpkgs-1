From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sensoterra: init at 2.0.1
Date: Wed, 30 Oct 2024 10:01:53 +0000
Message-ID: <352336.patch.702f6e3ce4d1@nixpkgs.nixlore.dev>
In-Reply-To: <352336@nixpkgs.nixlore.dev>
References: <352336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352336/commits/702f6e3ce4d1632700fc3fdc03c5699ef720c6c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Query Sensoterra probes using the Customer API

https://pypi.org/project/sensoterra/
---
 .../python-modules/sensoterra/default.nix     | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/sensoterra/default.nix

diff --git a/pkgs/development/python-modules/sensoterra/default.nix b/pkgs/development/python-modules/sensoterra/default.nix
new file mode 100644
index 000000000000..a592bd652fc3
--- /dev/null
+++ b/pkgs/development/python-modules/sensoterra/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "sensoterra";
+  version = "2.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-WfjTOns5OPU8+ufDeFdDGjURhBWUFfw/qRSHQazBL04=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Test require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "sensoterra" ];
+
+  meta = {
+    description = "Query Sensoterra probes using the Customer API";
+    homepage = "https://gitlab.com/sensoterra/public/python";
+    changelog = "https://gitlab.com/sensoterra/public/python/-/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f201fad95c5f..d9dac75cb925 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14217,6 +14217,8 @@ self: super: with self; {
 
   sensorpush-ble = callPackage ../development/python-modules/sensorpush-ble { };
 
+  sensoterra = callPackage ../development/python-modules/sensoterra { };
+
   sentencepiece = callPackage ../development/python-modules/sentencepiece {
     inherit (pkgs) sentencepiece;
   };
