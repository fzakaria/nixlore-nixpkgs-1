From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.friendly-traceback: init
Date: Thu, 23 Jan 2025 17:07:31 +0000
Message-ID: <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176/commits/067b299cf976fb57dcd82204941e2023bac00d7b
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for grist-core

Co-authored-by: phaer <hello@phaer.org>
---
 .../friendly-traceback/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/friendly-traceback/default.nix

diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
new file mode 100644
index 000000000000..1018787f6992
--- /dev/null
+++ b/pkgs/development/python-modules/friendly-traceback/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  asttokens,
+  executing,
+  pure-eval,
+  stack-data,
+  setuptools,
+  six,
+}:
+buildPythonPackage rec {
+  pname = "friendly-traceback";
+  version = "0.7.61";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jKFJ6k7/oRSp1DVAeNAlLbxT4pHNzGPyPjS4+2W6FfM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asttokens
+    executing
+    pure-eval
+    stack-data
+    six
+  ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "friendly_traceback" ];
+
+  meta = {
+    description = "Friendlier Python tracebacks";
+    homepage = "https://github.com/friendly-traceback/friendly-traceback";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bendlas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0eb9ac8bfdb4..af177956fc5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5251,6 +5251,8 @@ self: super: with self; {
 
   frida-python = callPackage ../development/python-modules/frida-python { };
 
+  friendly-traceback = callPackage ../development/python-modules/friendly-traceback { };
+
   frigidaire = callPackage ../development/python-modules/frigidaire { };
 
   frilouz = callPackage ../development/python-modules/frilouz { };
