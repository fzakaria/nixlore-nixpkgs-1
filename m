From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.ciscoconfparse2: init at 0.8.6
Date: Sat, 08 Mar 2025 13:50:29 +0000
Message-ID: <388215.patch.4a9d9027e093@nixpkgs.nixlore.dev>
In-Reply-To: <388215@nixpkgs.nixlore.dev>
References: <388215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388215/commits/4a9d9027e093cfade8e1a8e90b2a174e7c41eaae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to parse, audit, query, build and modify device configurations

https://github.com/mpenning/ciscoconfparse2
---
 .../ciscoconfparse2/default.nix               | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/ciscoconfparse2/default.nix

diff --git a/pkgs/development/python-modules/ciscoconfparse2/default.nix b/pkgs/development/python-modules/ciscoconfparse2/default.nix
new file mode 100644
index 000000000000..799f9f0cc700
--- /dev/null
+++ b/pkgs/development/python-modules/ciscoconfparse2/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  dnspython,
+  fetchFromGitHub,
+  hatchling,
+  hier-config,
+  loguru,
+  macaddress,
+  passlib,
+  pyparsing,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pyyaml,
+  rich,
+  scrypt,
+  tomlkit,
+  typeguard,
+}:
+
+buildPythonPackage rec {
+  pname = "ciscoconfparse2";
+  version = "0.8.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mpenning";
+    repo = "ciscoconfparse2";
+    tag = version;
+    hash = "sha256-ICv8H64aVC8Q/rl4lnSmBQ7CsaV3KtlIf/g3WZTJL9s=";
+  };
+
+  pythonRelaxDeps = [
+    "attrs"
+    "hier-config"
+    "passlib"
+    "typeguard"
+  ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    attrs
+    dnspython
+    hier-config
+    loguru
+    macaddress
+    passlib
+    pyparsing
+    pyyaml
+    rich
+    scrypt
+    tomlkit
+    typeguard
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "ciscoconfparse2" ];
+
+  disabledTests = [
+    # Fixtures are missing
+    "testParse_parse_syntax"
+    "testParse_syntax"
+    "testVal_IOSHSRPGroups"
+    "testVal_IOSSDWAN"
+    "testVal_junos_factory"
+    "testVal_JunosCfgLine"
+    "testValues_ccp_script_entry_cliapplication"
+    "testValues_Diff"
+    "testValues_IOSCfgLine"
+    "testValues_pickle"
+    "testValues_save_as_01"
+  ];
+
+  meta = {
+    description = "Module to parse, audit, query, build and modify device configurations";
+    homepage = "https://github.com/mpenning/ciscoconfparse2";
+    changelog = "https://github.com/mpenning/ciscoconfparse2/blob/${src.tag}/CHANGES.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 624906b40275..34ef209128cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2364,6 +2364,8 @@ self: super: with self; {
 
   ciscoconfparse = callPackage ../development/python-modules/ciscoconfparse { };
 
+  ciscoconfparse2 = callPackage ../development/python-modules/ciscoconfparse2 { };
+
   ciscomobilityexpress = callPackage ../development/python-modules/ciscomobilityexpress { };
 
   ciso8601 = callPackage ../development/python-modules/ciso8601 { };
