From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.basedtyping: init at 0.1.10
Date: Fri, 13 Dec 2024 06:46:03 +0000
Message-ID: <364817.patch.c413f31d69c5@nixpkgs.nixlore.dev>
In-Reply-To: <364817@nixpkgs.nixlore.dev>
References: <364817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364817/commits/c413f31d69c592de6b2d84bb01d8ccb58ceb023f
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/basedtyping/default.nix    | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/basedtyping/default.nix

diff --git a/pkgs/development/python-modules/basedtyping/default.nix b/pkgs/development/python-modules/basedtyping/default.nix
new file mode 100644
index 000000000000..63f3359ada54
--- /dev/null
+++ b/pkgs/development/python-modules/basedtyping/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pythonOlder,
+
+  # build-system
+  poetry-core,
+
+  # propagates
+  typing-extensions,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "basedtyping";
+  version = "0.1.10";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "KotlinIsland";
+    repo = "basedtyping";
+    tag = "v${version}";
+    hash = "sha256-IpIMO75jqJDzDgRPVEi6g7AprGeBeKbVH99XPDYUzTM=";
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
+  pythonImportsCheck = [
+    "basedtyping"
+    "basedtyping.runtime_only"
+    "basedtyping.transformer"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utilities for basedmypy";
+    homepage = "https://github.com/KotlinIsland/basedtyping";
+    changelog = "https://github.com/KotlinIsland/basedtyping/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ perchun ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24b154a3183b..acf3d5f57429 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1500,6 +1500,8 @@ self: super: with self; {
 
   base64io = callPackage ../development/python-modules/base64io { };
 
+  basedtyping = callPackage ../development/python-modules/basedtyping { };
+
   baseline = callPackage ../development/python-modules/baseline { };
 
   baselines = callPackage ../development/python-modules/baselines { };
