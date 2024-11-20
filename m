From: "Antoine VIALLON" <antoine.viallon@thalesgroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snmpsim: init at 1.1.7
Date: Wed, 20 Nov 2024 16:49:09 +0000
Message-ID: <357596.patch.717d47f31e7f@nixpkgs.nixlore.dev>
In-Reply-To: <357596@nixpkgs.nixlore.dev>
References: <357596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357596/commits/717d47f31e7f4918ba57e4fd23542dced57537aa
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snmpsim/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/snmpsim/default.nix

diff --git a/pkgs/development/python-modules/snmpsim/default.nix b/pkgs/development/python-modules/snmpsim/default.nix
new file mode 100644
index 000000000000..c1870d91d16b
--- /dev/null
+++ b/pkgs/development/python-modules/snmpsim/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pysnmp,
+  poetry-core,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "snmpsim";
+  version = "1.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lextudio";
+    repo = "snmpsim";
+    rev = "v${version}";
+    hash = "sha256-ku2u6/sMGf4P716B9qlhCNerslZ3txQh7V+Bq7DUvVk=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ pysnmp ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  meta = {
+    homepage = "https://github.com/lextudio/snmpsim";
+    description = "SNMP Simulator";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ aviallon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95ba57162dae..b4e5f338cec1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14779,6 +14779,8 @@ self: super: with self; {
 
   snitun = callPackage ../development/python-modules/snitun { };
 
+  snmpsim = callPackage ../development/python-modules/snmpsim { };
+
   snorkel = callPackage ../development/python-modules/snorkel { };
 
   snowballstemmer = callPackage ../development/python-modules/snowballstemmer { };
