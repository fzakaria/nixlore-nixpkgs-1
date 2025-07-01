From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.calmsize: init at 0.1.3
Date: Tue, 01 Jul 2025 10:16:21 +0000
Message-ID: <421451.patch.af6922a69c39@nixpkgs.nixlore.dev>
In-Reply-To: <421451@nixpkgs.nixlore.dev>
References: <421451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421451/commits/af6922a69c39cfe04f219eb29263cd5e6e4fe6f6
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/calmsize/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/calmsize/default.nix

diff --git a/pkgs/development/python-modules/calmsize/default.nix b/pkgs/development/python-modules/calmsize/default.nix
new file mode 100644
index 000000000000..10a55e2e2ff1
--- /dev/null
+++ b/pkgs/development/python-modules/calmsize/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "calmsize";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Stonesjtu";
+    repo = "calmsize";
+    tag = version;
+    hash = "sha256-D4UMzgYq++w6+Od0t9mDP4S+3Tc/ME5++NOlozXXALQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "calmsize" ];
+
+  meta = {
+    description = "Take a number of bytes and return a human-readable string";
+    homepage = "https://github.com/Stonesjtu/calmsize";
+    changelog = "https://github.com/Stonesjtu/calmsize/blob/${version}/CHANGES.md";
+    license = lib.licenses.zpl21;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d3262b216a4..5f4d3895fc5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2233,6 +2233,8 @@ self: super: with self; {
 
   calmjs-types = callPackage ../development/python-modules/calmjs-types { };
 
+  calmsize = callPackage ../development/python-modules/calmsize { };
+
   calver = callPackage ../development/python-modules/calver { };
 
   calysto = callPackage ../development/python-modules/calysto { };
