From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.python-obfuscator: init at 0.0.2
Date: Sun, 06 Apr 2025 08:43:48 +0000
Message-ID: <396514.patch.fb82e8a2a1db@nixpkgs.nixlore.dev>
In-Reply-To: <396514@nixpkgs.nixlore.dev>
References: <396514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396514/commits/fb82e8a2a1db714110f01c8dc6b6dbd9390d4d92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to obfuscate code

https://github.com/davidteather/python-obfuscator
---
 .../python-obfuscator/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-obfuscator/default.nix

diff --git a/pkgs/development/python-modules/python-obfuscator/default.nix b/pkgs/development/python-modules/python-obfuscator/default.nix
new file mode 100644
index 000000000000..4f1a8cba456e
--- /dev/null
+++ b/pkgs/development/python-modules/python-obfuscator/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  regex,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-obfuscator";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "davidteather";
+    repo = "python-obfuscator";
+    tag = "V${version}";
+    hash = "sha256-LUD+9vNd1sdigbKG2tm5hE3zLtmor/2LqsIarUWS2Ek=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ regex ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "python_obfuscator" ];
+
+  meta = {
+    description = "Module to obfuscate code";
+    homepage = "https://github.com/davidteather/python-obfuscator";
+    changelog = "https://github.com/davidteather/python-obfuscator/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f90da81df219..01783229d96c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13999,6 +13999,8 @@ self: super: with self; {
 
   python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
 
+  python-obfuscator = callPackage ../development/python-modules/python-obfuscator { };
+
   python-octaviaclient = callPackage ../development/python-modules/python-octaviaclient { };
 
   python-olm = callPackage ../development/python-modules/python-olm { };
