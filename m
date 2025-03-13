From: "lzcnt" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexpect: init at 1.0.22 (#388026)
Date: Thu, 13 Mar 2025 22:27:35 +0000
Message-ID: <389662.patch.b3be0ab18c44@nixpkgs.nixlore.dev>
In-Reply-To: <389662@nixpkgs.nixlore.dev>
References: <389662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389662/commits/b3be0ab18c449df4f522e0b71607ef5604700ae6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a44351c74727a4b66f98137397f6b526eca0d4b2)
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
index 96af9ef7c1d6..e597ba0191fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11543,6 +11543,8 @@ self: super: with self; {
 
   pyexiftool = callPackage ../development/python-modules/pyexiftool { };
 
+  pyexpect = callPackage ../development/python-modules/pyexpect { };
+
   pyexploitdb = callPackage ../development/python-modules/pyexploitdb { };
 
   pyezviz = callPackage ../development/python-modules/pyezviz { };
