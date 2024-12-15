From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python312Packages.kneaddata: init at 0.7.7-alpha
Date: Sun, 15 Dec 2024 00:41:24 +0000
Message-ID: <365270.patch.7c8e03d3efda@nixpkgs.nixlore.dev>
In-Reply-To: <365270@nixpkgs.nixlore.dev>
References: <365270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365270/commits/7c8e03d3efdac095a1826ac4e09296b921a6b783
X-GitHub-Login: alexnils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kneaddata/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/kneaddata/default.nix

diff --git a/pkgs/development/python-modules/kneaddata/default.nix b/pkgs/development/python-modules/kneaddata/default.nix
new file mode 100644
index 000000000000..84e05e1e6b6b
--- /dev/null
+++ b/pkgs/development/python-modules/kneaddata/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  unittestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "kneaddata";
+  version = "0.7.7-alpha";
+  pyproject = true;
+
+  dependencies = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "biobakery";
+    repo = "kneaddata";
+    rev = "refs/tags/${version}";
+    hash = "sha256-8pXabwMGNZETEXP0A31SInj37pvogyKpJAaAY7aTyns=";
+  };
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  unittestFlagsArray = [ "kneaddata/tests/ '*.py'" ];
+
+  pythonImportsCheck = [ "kneaddata" ];
+
+  meta = {
+    description = "Quality control tool for metagenomic and metatranscriptomic sequencing data";
+    homepage = "https://github.com/biobakery/kneaddata";
+    changelog = "https://github.com/biobakery/kneaddata/releases";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    mainProgram = "kneaddata";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe63b5e8b43b..8aa17ad9b50e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6989,6 +6989,8 @@ self: super: with self; {
 
   knack = callPackage ../development/python-modules/knack { };
 
+  kneaddata = callPackage ../development/python-modules/kneaddata { };
+
   kneed = callPackage ../development/python-modules/kneed { };
 
   knocki = callPackage ../development/python-modules/knocki { };
