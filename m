From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.depyf: init at 0.18.0
Date: Mon, 03 Feb 2025 22:30:31 +0000
Message-ID: <379198.patch.d4e655c973b9@nixpkgs.nixlore.dev>
In-Reply-To: <379198@nixpkgs.nixlore.dev>
References: <379198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379198/commits/d4e655c973b9dd36c90903956415e8c45f3ebe36
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/depyf/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/depyf/default.nix

diff --git a/pkgs/development/python-modules/depyf/default.nix b/pkgs/development/python-modules/depyf/default.nix
new file mode 100644
index 000000000000..3792e9997a28
--- /dev/null
+++ b/pkgs/development/python-modules/depyf/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  astor,
+  dill,
+  filelock,
+}:
+
+buildPythonPackage rec {
+  pname = "depyf";
+  version = "0.18.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uZ8MODvpSa5F1dYG/kRMcfN1tVpXuNayDnhWZw1SEw0=";
+  };
+
+  # don't try to read git commit
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'commit_id = get_git_commit_id()' 'commit_id = None'
+  '';
+
+  propagatedBuildInputs = [
+    astor
+    dill
+    filelock
+  ];
+
+  pythonImportCheck = [ "depyf" ];
+
+  meta = with lib; {
+    description = "Decompile python functions, from bytecode to source code";
+    homepage = "https://github.com/thuml/depyf";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4db0f3cde516..f0c565079787 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3214,6 +3214,8 @@ self: super: with self; {
 
   deprecation-alias = callPackage ../development/python-modules/deprecation-alias { };
 
+  depyf = callPackage ../development/python-modules/depyf { };
+
   derpconf = callPackage ../development/python-modules/derpconf { };
 
   desktop-entry-lib = callPackage ../development/python-modules/desktop-entry-lib { };
