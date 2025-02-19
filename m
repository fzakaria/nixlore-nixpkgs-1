From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.asserts: init at 0.13.1
Date: Wed, 19 Feb 2025 14:50:12 +0000
Message-ID: <383403.patch.9ffaad9af2ca@nixpkgs.nixlore.dev>
In-Reply-To: <383403@nixpkgs.nixlore.dev>
References: <383403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383403/commits/9ffaad9af2ca460fdc441623d1017fb2d051df6b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asserts/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/asserts/default.nix

diff --git a/pkgs/development/python-modules/asserts/default.nix b/pkgs/development/python-modules/asserts/default.nix
new file mode 100644
index 000000000000..76be0c518057
--- /dev/null
+++ b/pkgs/development/python-modules/asserts/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  typing-extensions,
+
+  # tests
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "asserts";
+  version = "0.13.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "srittau";
+    repo = "python-asserts";
+    tag = "v${version}";
+    hash = "sha256-hjTzGCcURI0NH9pgZ6KB0J3tSbgIaneDnWr8zrLVG6M=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "asserts"
+  ];
+
+  meta = {
+    description = "Stand-alone Assertions for Python";
+    homepage = "https://github.com/srittau/python-asserts";
+    changelog = "https://github.com/srittau/python-asserts/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c30a1d273f9..4e1975ab7324 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -894,6 +894,8 @@ self: super: with self; {
 
   assay = callPackage ../development/python-modules/assay { };
 
+  asserts = callPackage ../development/python-modules/asserts { };
+
   assertpy = callPackage ../development/python-modules/assertpy { };
 
   asterisk-mbox = callPackage ../development/python-modules/asterisk-mbox { };
