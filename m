From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.smoke-zephyr: init at 2.0.1
Date: Mon, 14 Oct 2024 15:15:48 +0000
Message-ID: <348550.patch.afd4fc1db1b7@nixpkgs.nixlore.dev>
In-Reply-To: <348550@nixpkgs.nixlore.dev>
References: <348550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348550/commits/afd4fc1db1b75c49ac6359366713a72a20f07792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python utility collection

https://github.com/zeroSteiner/smoke-zephyr
---
 .../python-modules/smoke-zephyr/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/smoke-zephyr/default.nix

diff --git a/pkgs/development/python-modules/smoke-zephyr/default.nix b/pkgs/development/python-modules/smoke-zephyr/default.nix
new file mode 100644
index 000000000000..0f85fae942de
--- /dev/null
+++ b/pkgs/development/python-modules/smoke-zephyr/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonOlder,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "smoke-zephyr";
+  version = "2.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "zeroSteiner";
+    repo = "smoke-zephyr";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XZj8sxEWYv5z1x7LKb0T3L7MWSZbWr7lAIyjWekN+WY=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/utilities.py \
+      --replace-fail "assertEquals" "assertEqual"
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "smoke_zephyr" ];
+
+  meta = {
+    description = "Python utility collection";
+    homepage = "https://github.com/zeroSteiner/smoke-zephyr";
+    changelog = "https://github.com/zeroSteiner/smoke-zephyr/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5ab7a122c30..85b5c28b9e5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14529,6 +14529,8 @@ self: super: with self; {
 
   smmap = callPackage ../development/python-modules/smmap { };
 
+  smoke-zephyr = callPackage ../development/python-modules/smoke-zephyr { };
+
   smpplib = callPackage ../development/python-modules/smpplib { };
 
   smpp-pdu = callPackage ../development/python-modules/smpp-pdu { };
