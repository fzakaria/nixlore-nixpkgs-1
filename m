From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.giving: init at 0.3.6
Date: Sun, 02 Feb 2025 21:39:56 +0000
Message-ID: <378941.patch.54cf86fd2cb0@nixpkgs.nixlore.dev>
In-Reply-To: <378941@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941/commits/54cf86fd2cb0d535cff4d5bc9d9e1f0a393728a6
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giving/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/giving/default.nix

diff --git a/pkgs/development/python-modules/giving/default.nix b/pkgs/development/python-modules/giving/default.nix
new file mode 100644
index 000000000000..41ee9c8f6162
--- /dev/null
+++ b/pkgs/development/python-modules/giving/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  asttokens,
+  hatchling,
+  reactivex,
+  varname,
+}:
+
+buildPythonPackage rec {
+  pname = "giving";
+  version = "0.4.3";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-M3J/sFJfXZJyV8aOewJFx4n567nOY+QgwG5Aa+8KxsI=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    asttokens
+    reactivex
+    varname
+  ];
+
+  pythonImportsCheck = [ "giving" ];
+
+  meta = {
+    description = "Reactive logging";
+    homepage = "https://github.com/breuleux/giving";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0bb917d4e2d..3ac66f4eb621 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5339,6 +5339,8 @@ self: super: with self; {
 
   glymur = callPackage ../development/python-modules/glymur { };
 
+  giving = callPackage ../development/python-modules/giving { };
+
   gmpy2 = callPackage ../development/python-modules/gmpy2 { };
 
   gmpy = callPackage ../development/python-modules/gmpy { };
