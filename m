From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyexpect: init at 1.0.22
Date: Fri, 07 Mar 2025 21:02:33 +0000
Message-ID: <388026.patch.71a371736de1@nixpkgs.nixlore.dev>
In-Reply-To: <388026@nixpkgs.nixlore.dev>
References: <388026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388026/commits/71a371736de19fd9553c252a32dfadbde3fada2a
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyexpect/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyexpect/default.nix

diff --git a/pkgs/development/python-modules/pyexpect/default.nix b/pkgs/development/python-modules/pyexpect/default.nix
new file mode 100644
index 000000000000..70acc2ffd1d4
--- /dev/null
+++ b/pkgs/development/python-modules/pyexpect/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyexpect";
+  version = "1.0.22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dwt";
+    repo = "pyexpect";
+    tag = version;
+    hash = "sha256-2c+lIpw1q5vF/+7oaVpu743n+xxzf23wXce8oFA7jKw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyexpect" ];
+
+  meta = {
+    changelog = "https://dwt/pyexpect/releases/tag/${version}";
+    description = "Minimal but very flexible implementation of the expect pattern";
+    homepage = "https://github.com/dwt/pyexpect";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ lzcunt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d07af8fb5894..28ad7748df14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12024,6 +12024,8 @@ self: super: with self; {
 
   pyexiftool = callPackage ../development/python-modules/pyexiftool { };
 
+  pyexpect = callPackage ../development/python-modules/pyexpect { };
+
   pyexploitdb = callPackage ../development/python-modules/pyexploitdb { };
 
   pyezviz = callPackage ../development/python-modules/pyezviz { };
