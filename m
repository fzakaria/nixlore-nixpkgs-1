From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.standard-mailcap: init at 3.13.0
Date: Sun, 15 Dec 2024 21:45:38 +0000
Message-ID: <365443.patch.d5e921608751@nixpkgs.nixlore.dev>
In-Reply-To: <365443@nixpkgs.nixlore.dev>
References: <365443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365443/commits/d5e92160875179dd44f70ef517835ed79201f55c
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../standard-mailcap/default.nix              | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-mailcap/default.nix

diff --git a/pkgs/development/python-modules/standard-mailcap/default.nix b/pkgs/development/python-modules/standard-mailcap/default.nix
new file mode 100644
index 000000000000..8544a7f06dd3
--- /dev/null
+++ b/pkgs/development/python-modules/standard-mailcap/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "standard-mailcap";
+  version = "3.13.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "python-deadlib";
+    tag = "v${version}";
+    hash = "sha256-9mtQi5ufxP6xRonTrFC3oWFpWLbJraAmdQYozP3evgc=";
+    sparseCheckout = [ "mailcap" ];
+  };
+
+  build-system = [ setuptools ];
+  sourceRoot = "${src.name}/mailcap";
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "mailcap" ];
+
+  meta = {
+    description = "Standard library mailcap redistribution";
+    homepage = "https://github.com/youknowone/python-deadlib";
+    license = lib.licenses.psfl;
+    maintainers = [ lib.maintainers.lucc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3aad48eeb4c9..6db91e8cd305 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16749,6 +16749,9 @@ self: super: with self; {
     else
       null;
 
+  standard-mailcap =
+    if pythonOlder "3.13" then null else callPackage ../development/python-modules/standard-mailcap { };
+
   standard-pipes =
     if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-pipes { } else null;
 
