From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.friendly-traceback: init
Date: Wed, 26 Jun 2024 12:28:51 +0000
Message-ID: <322633.patch.db42ab0ea11d@nixpkgs.nixlore.dev>
In-Reply-To: <322633@nixpkgs.nixlore.dev>
References: <322633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322633/commits/db42ab0ea11dd7e0411d2d318cf87c42d319ff24
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for grist-core
---
 .../friendly-traceback/default.nix            | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/friendly-traceback/default.nix

diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
new file mode 100644
index 000000000000..d97928d936e9
--- /dev/null
+++ b/pkgs/development/python-modules/friendly-traceback/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  isPyPy,
+  pytestCheckHook,
+  asttokens,
+  executing,
+  pure-eval,
+  stack-data,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "friendly-traceback";
+  version = "0.7.61";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jKFJ6k7/oRSp1DVAeNAlLbxT4pHNzGPyPjS4+2W6FfM=";
+  };
+
+  propagatedBuildInputs = [
+    asttokens
+    executing
+    pure-eval
+    stack-data
+    six
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Friendlier Python tracebacks";
+    homepage = "https://github.com/friendly-traceback/friendly-traceback";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bendlas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff5188e5e649..d8f28342b371 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4590,6 +4590,8 @@ self: super: with self; {
 
   frida-python = callPackage ../development/python-modules/frida-python { };
 
+  friendly-traceback = callPackage ../development/python-modules/friendly-traceback { };
+
   frigidaire = callPackage ../development/python-modules/frigidaire { };
 
   frilouz = callPackage ../development/python-modules/frilouz { };
