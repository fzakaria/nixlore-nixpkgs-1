From: "13621" <test@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.plyara: init at 2.1.1
Date: Sat, 07 Dec 2024 19:23:54 +0000
Message-ID: <362909.patch.205a24071cff@nixpkgs.nixlore.dev>
In-Reply-To: <362909@nixpkgs.nixlore.dev>
References: <362909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362909/commits/205a24071cff0f6e531c85eea7584853d95a00c4
X-GitHub-Login: 13621
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plyara/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/plyara/default.nix

diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
new file mode 100644
index 000000000000..ecb09a6df83b
--- /dev/null
+++ b/pkgs/development/python-modules/plyara/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  setuptools,
+  ply,
+}:
+
+buildPythonPackage rec {
+  pname = "plyara";
+  version = "2.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10"; # https://github.com/plyara/plyara: "Plyara requires Python 3.10+"
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-n1/LT8a5RKkuwpedzFTZzzoCsWbJm/755y1TTHq5Hm0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    ply
+  ];
+
+  pythonImportsCheck = [
+    "plyara"
+  ];
+
+  meta = {
+    description = "Parse YARA rules";
+    homepage = "https://pypi.org/project/plyara/";
+    changelog = "https://github.com/plyara/plyara/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ _13621 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64bcd45ff429..c0956a6b24f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10795,6 +10795,8 @@ self: super: with self; {
 
   ply = callPackage ../development/python-modules/ply { };
 
+  plyara = callPackage ../development/python-modules/plyara { };
+
   plyer = callPackage ../development/python-modules/plyer { };
 
   plyfile = callPackage ../development/python-modules/plyfile { };
