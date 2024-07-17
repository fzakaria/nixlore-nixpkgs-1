From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clingo: init
Date: Wed, 17 Jul 2024 15:58:02 +0000
Message-ID: <327955.patch.bf3cfff65a6f@nixpkgs.nixlore.dev>
In-Reply-To: <327955@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955/commits/bf3cfff65a6fdbc274bfa2cb0e7d1ed1e6a45bc8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clingo/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/clingo/default.nix

diff --git a/pkgs/development/python-modules/clingo/default.nix b/pkgs/development/python-modules/clingo/default.nix
new file mode 100644
index 000000000000..1493e16854cb
--- /dev/null
+++ b/pkgs/development/python-modules/clingo/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  cffi,
+  clingo,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  inherit (clingo) pname version src;
+
+  postPatch = ''
+    cd libpyclingo
+    python compile.py h
+  '';
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  dependencies = [ cffi ];
+  nativeBuildInputs = [ python ];
+  nativeCheckInputs = [ pytestCheckHook ];
+  buildInputs = [ clingo ];
+
+  pythonImportsCheck = [ "clingo" ];
+
+  meta = {
+    inherit (clingo.meta)
+      description
+      license
+      platforms
+      homepage
+      ;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    downloadPage = "https://pypi.org/project/clingo/";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 650b57cff07c..b8fa20088987 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2319,6 +2319,10 @@ self: super: with self; {
 
   clikit = callPackage ../development/python-modules/clikit { };
 
+  clingo = callPackage ../development/python-modules/clingo {
+    inherit (pkgs) clingo;
+  };
+
   clint = callPackage ../development/python-modules/clint { };
 
   clintermission = callPackage ../development/python-modules/clintermission { };
