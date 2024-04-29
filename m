From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/45] python3Packages.libmodi-python: init at 20240305
Date: Mon, 29 Apr 2024 12:59:45 +0000
Message-ID: <307751.patch.71a5147a16cc@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/71a5147a16ccb97b7c51e31a0d1f5651ab32436d
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libmodi-python/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libmodi-python/default.nix

diff --git a/pkgs/development/python-modules/libmodi-python/default.nix b/pkgs/development/python-modules/libmodi-python/default.nix
new file mode 100644
index 000000000000..9778d70c43d2
--- /dev/null
+++ b/pkgs/development/python-modules/libmodi-python/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  zlib,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "libmodi-python";
+  version = "20240305";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-cZy1/RdFbT6OwIT/+MCVpdzRO8sz0P3I6EtcI9HdfNI=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ zlib ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pymodi" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libmodi/releases/tag/${version}";
+    description = "Python bindings module for libmodi";
+    downloadPage = "https://github.com/libyal/libmodi/releases";
+    homepage = "https://github.com/libyal/libmodi";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10106426c475..89bffdfcedc4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6683,6 +6683,8 @@ self: super: with self; {
 
   libmambapy = callPackage ../development/python-modules/libmambapy { };
 
+  libmodi-python = callPackage ../development/python-modules/libmodi-python { };
+
   libmodulemd = lib.pipe pkgs.libmodulemd [
     toPythonModule
     (p:
