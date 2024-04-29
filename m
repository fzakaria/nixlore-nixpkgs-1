From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/45] python3Packages.libfsapfs-python: init at 20240218
Date: Mon, 29 Apr 2024 12:59:34 +0000
Message-ID: <307751.patch.1cf578bc1480@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/1cf578bc148040497544ba5ca2cd346e5d7607c6
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsapfs-python/default.nix              | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsapfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfsapfs-python/default.nix b/pkgs/development/python-modules/libfsapfs-python/default.nix
new file mode 100644
index 000000000000..b1b0fd0ddad4
--- /dev/null
+++ b/pkgs/development/python-modules/libfsapfs-python/default.nix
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
+  pname = "libfsapfs-python";
+  version = "20240218";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-88F2RrVw9+JitNyg3mnkkMaWHKBDZoYxdvfeDRe+slw=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ zlib ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfsapfs" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfsapfs/releases/tag/${version}";
+    description = "Python bindings module for libfsapfs";
+    downloadPage = "https://github.com/libyal/libfsapfs/releases";
+    homepage = "https://github.com/libyal/libfsapfs";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4dad43f1aea8..86be3ce66804 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6635,6 +6635,8 @@ self: super: with self; {
     inherit python;
   });
 
+  libfsapfs-python = callPackage ../development/python-modules/libfsapfs-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
