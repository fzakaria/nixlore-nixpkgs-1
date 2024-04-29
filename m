From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/45] python3Packages.libfvde-python: init at 20240113
Date: Mon, 29 Apr 2024 12:59:40 +0000
Message-ID: <307751.patch.89d692bf0ad9@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/89d692bf0ad90d484deb61a76fc0c1c30f88a36f
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libfvde-python/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfvde-python/default.nix

diff --git a/pkgs/development/python-modules/libfvde-python/default.nix b/pkgs/development/python-modules/libfvde-python/default.nix
new file mode 100644
index 000000000000..f768e3fb499a
--- /dev/null
+++ b/pkgs/development/python-modules/libfvde-python/default.nix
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
+  pname = "libfvde-python";
+  version = "20240113";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GN9Je1s2w2o/ps9zZaZgajJiuHWd8vbAmHpqRfBdssg=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ zlib ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfvde" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfvde/releases/tag/${version}";
+    description = "Python bindings module for libfvde";
+    downloadPage = "https://github.com/libyal/libfvde/releases";
+    homepage = "https://github.com/libyal/libfvde";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b653f933198..34829548cdcd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6647,6 +6647,8 @@ self: super: with self; {
 
   libfsxfs-python = callPackage ../development/python-modules/libfsxfs-python { };
 
+  libfvde-python = callPackage ../development/python-modules/libfvde-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
