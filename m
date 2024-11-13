From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python312Packages.pyevermizer: init at 0.48.0
Date: Wed, 13 Nov 2024 00:59:52 +0000
Message-ID: <355563.patch.6fef59bf2652@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/6fef59bf26522b2cd28bb883bd1494962c352d0e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyevermizer/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyevermizer/default.nix

diff --git a/pkgs/development/python-modules/pyevermizer/default.nix b/pkgs/development/python-modules/pyevermizer/default.nix
new file mode 100644
index 000000000000..8292f42ab8d1
--- /dev/null
+++ b/pkgs/development/python-modules/pyevermizer/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  nix-update-script,
+}:
+buildPythonPackage rec {
+  pname = "pyevermizer";
+  version = "0.48.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9TNqiWzc/0sUN+FC9t9j/LYRyJFptdn/VBek5n3QZVs=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pyevermizer" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python wrapper for Secret of Evermore Randomizer";
+    homepage = "https://github.com/black-sliver/pyevermizer";
+    license = with lib.licenses; [
+      gpl3Only
+      lgpl3Only
+    ];
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 566d84317513..5ac7185637a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11479,6 +11479,8 @@ self: super: with self; {
 
   pyerfa = callPackage ../development/python-modules/pyerfa { };
 
+  pyevermizer = callPackage ../development/python-modules/pyevermizer { };
+
   pyevmasm = callPackage ../development/python-modules/pyevmasm { };
 
   pyevilgenius = callPackage ../development/python-modules/pyevilgenius { };
