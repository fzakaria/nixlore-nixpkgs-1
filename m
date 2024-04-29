From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/45] python3Packages.libfsxfs-python: init at 20240222
Date: Mon, 29 Apr 2024 12:59:39 +0000
Message-ID: <307751.patch.46b31cac42cd@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/46b31cac42cd47383d726b392f1fecf2533ee329
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsxfs-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsxfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfsxfs-python/default.nix b/pkgs/development/python-modules/libfsxfs-python/default.nix
new file mode 100644
index 000000000000..24f0aa91a25c
--- /dev/null
+++ b/pkgs/development/python-modules/libfsxfs-python/default.nix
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
+  pname = "libfsxfs-python";
+  version = "20240222";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-s5W6rGh+WbFGf7uIU4Cy38EumdMu7GdWHxxBpAN3x5c=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfsxfs" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfsxfs/releases/tag/${version}";
+    description = "Python bindings module for libfsxfs";
+    downloadPage = "https://github.com/libyal/libfsxfs/releases";
+    homepage = "https://github.com/libyal/libfsxfs";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc0e0a1f93ff..7b653f933198 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6645,6 +6645,8 @@ self: super: with self; {
 
   libfsntfs-python = callPackage ../development/python-modules/libfsntfs-python { };
 
+  libfsxfs-python = callPackage ../development/python-modules/libfsxfs-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
