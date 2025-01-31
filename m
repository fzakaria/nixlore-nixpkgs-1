From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.sectxt: init at 0.9.6
Date: Fri, 31 Jan 2025 13:40:56 +0000
Message-ID: <378273.patch.34e43a34d4e6@nixpkgs.nixlore.dev>
In-Reply-To: <378273@nixpkgs.nixlore.dev>
References: <378273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378273/commits/34e43a34d4e61e07ead911adb313fc4884bb25ed
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sectxt/default.nix         | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/sectxt/default.nix

diff --git a/pkgs/development/python-modules/sectxt/default.nix b/pkgs/development/python-modules/sectxt/default.nix
new file mode 100644
index 000000000000..186ffe143690
--- /dev/null
+++ b/pkgs/development/python-modules/sectxt/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonOlder,
+  requests,
+  python-dateutil,
+  langcodes,
+  pgpy-dtc,
+  validators,
+  requests-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sectxt";
+  version = "0.9.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "DigitalTrustCenter";
+    repo = "sectxt";
+    tag = version;
+    hash = "sha256-49YxhcOpi1wofKMRuNxt8esBtfaSoBrGu+yBCRFWZYY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    python-dateutil
+    langcodes
+    pgpy-dtc
+    validators
+  ];
+
+  pythonRelaxDeps = [
+    "requests"
+    "langcodes"
+    "pgpy-dtc"
+    "validators"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [ "sectxt" ];
+
+  meta = {
+    homepage = "https://github.com/DigitalTrustCenter/sectxt";
+    changelog = "https://github.com/DigitalTrustCenter/sectxt/releases/tag/${src.tag}";
+    description = "security.txt parser and validator";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ networkexception ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 121f532055c8..67f371aaf081 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14650,6 +14650,8 @@ self: super: with self; {
 
   sectools = callPackage ../development/python-modules/sectools { };
 
+  sectxt = callPackage ../development/python-modules/sectxt { };
+
   seedir = callPackage ../development/python-modules/seedir { };
 
   seekpath = callPackage ../development/python-modules/seekpath { };
