From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.idstools: init at 0.6.5
Date: Sat, 01 Feb 2025 21:03:19 +0000
Message-ID: <378643.patch.fc8934bbeda6@nixpkgs.nixlore.dev>
In-Reply-To: <378643@nixpkgs.nixlore.dev>
References: <378643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378643/commits/fc8934bbeda65a9a94bbbc0b24c02269913f1e62
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to work with Snort and Suricata Rule and Event

https://github.com/jasonish/py-idstools
---
 .../python-modules/idstools/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/idstools/default.nix

diff --git a/pkgs/development/python-modules/idstools/default.nix b/pkgs/development/python-modules/idstools/default.nix
new file mode 100644
index 000000000000..54528caddb65
--- /dev/null
+++ b/pkgs/development/python-modules/idstools/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  python-dateutil,
+  pythonOlder,
+  setuptools,
+  sphinx,
+  sphinxcontrib-programoutput,
+}:
+
+buildPythonPackage rec {
+  pname = "idstools";
+  version = "0.6.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "jasonish";
+    repo = "py-idstools";
+    tag = version;
+    hash = "sha256-sDar3piE9elMKQ6sg+gUw95Rr/RJOSCfV0VFiBURNg4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    python-dateutil
+    sphinx
+    sphinxcontrib-programoutput
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "idstools" ];
+
+  meta = {
+    description = "Module to work with Snort and Suricata Rule and Event";
+    homepage = "https://github.com/jasonish/py-idstools";
+    changelog = "https://github.com/jasonish/py-idstools/releases/tag/${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a51a956972de..551adb9ee529 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6221,6 +6221,8 @@ self: super: with self; {
 
   idna-ssl = callPackage ../development/python-modules/idna-ssl { };
 
+  idstools = callPackage ../development/python-modules/idstools { };
+
   ifaddr = callPackage ../development/python-modules/ifaddr { };
 
   ifconfig-parser = callPackage ../development/python-modules/ifconfig-parser { };
