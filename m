From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python313Packages.libbs: enable tests
Date: Mon, 30 Dec 2024 05:26:51 +0000
Message-ID: <369305.patch.efb8296294cb@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/efb8296294cb3fe1790b29126e9b144a7aeffb0f
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libbs/default.nix          | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
index a31af467594b..8f004b52fa4e 100644
--- a/pkgs/development/python-modules/libbs/default.nix
+++ b/pkgs/development/python-modules/libbs/default.nix
@@ -10,10 +10,11 @@
   psutil,
   pycparser,
   pyhidra,
+  pytestCheckHook,
   setuptools,
   toml,
   tqdm,
-  wheel,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -31,23 +32,35 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    toml
-    pycparser
-    prompt-toolkit
-    tqdm
-    jfx-bridge
+    filelock
     ghidra-bridge
+    jfx-bridge
+    platformdirs
+    prompt-toolkit
     psutil
+    pycparser
     pyhidra
-    platformdirs
-    filelock
+    toml
+    tqdm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "libbs" ];
 
+  disabledTests = [
+    "test_change_watcher_plugin_cli"
+    "test_ghidra_artifact_watchers"
+    "TestHeadlessInterfaces"
+  ];
+
   meta = {
     description = "Library for writing plugins in any decompiler: includes API lifting, common data formatting, and GUI abstraction";
     homepage = "https://github.com/binsync/libbs";
+    changelog = "https://github.com/binsync/libbs/releases/tag/${src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ scoder12 ];
   };
