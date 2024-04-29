From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/45] python3Packages.libvhdi-python: init at 20240303
Date: Mon, 29 Apr 2024 12:59:55 +0000
Message-ID: <307751.patch.2d460d9a6831@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/2d460d9a683115d5a66f30a4b91776a8abdb023f
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libvhdi-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvhdi-python/default.nix

diff --git a/pkgs/development/python-modules/libvhdi-python/default.nix b/pkgs/development/python-modules/libvhdi-python/default.nix
new file mode 100644
index 000000000000..af2683b3f46d
--- /dev/null
+++ b/pkgs/development/python-modules/libvhdi-python/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "libvhdi-python";
+  version = "20240303";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-p5Se/gk6g2DdBEYk1IkwAs5VvkTnbq4Xe+7WNlnvKCc=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyvhdi" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libvhdi/releases/tag/${version}";
+    description = "Python bindings module for libvhdi";
+    downloadPage = "https://github.com/libyal/libvhdi/releases";
+    homepage = "https://github.com/libyal/libvhdi";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3934b082825a..5f46b41d6a84 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6806,6 +6806,8 @@ self: super: with self; {
     inherit (pkgs) libversion;
   };
 
+  libvhdi-python = callPackage ../development/python-modules/libvhdi-python { };
+
   libvirt = callPackage ../development/python-modules/libvirt {
     inherit (pkgs) libvirt;
   };
