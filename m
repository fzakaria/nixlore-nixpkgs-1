From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/45] python3Packages.libvshadow-python: init at 20240229
Date: Mon, 29 Apr 2024 12:59:59 +0000
Message-ID: <307751.patch.eb9bb5427383@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/eb9bb5427383724c98f020d698e25a3cb5ab69fc
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvshadow-python/default.nix             | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvshadow-python/default.nix

diff --git a/pkgs/development/python-modules/libvshadow-python/default.nix b/pkgs/development/python-modules/libvshadow-python/default.nix
new file mode 100644
index 000000000000..5be7197ea6b3
--- /dev/null
+++ b/pkgs/development/python-modules/libvshadow-python/default.nix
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
+  pname = "libvshadow-python";
+  version = "20240229";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3tp3ceYfa557jzAsUlCgr+GOjRmnq9Va5x7so3UX/aY=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyvshadow" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libvshadow/releases/tag/${version}";
+    description = "Python bindings module for libvshadow";
+    downloadPage = "https://github.com/libyal/libvshadow/releases";
+    homepage = "https://github.com/libyal/libvshadow";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7e27a64b29d..d3c7cb43753e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6818,6 +6818,8 @@ self: super: with self; {
 
   libvsgpt-python = callPackage ../development/python-modules/libvsgpt-python { };
 
+  libvshadow-python = callPackage ../development/python-modules/libvshadow-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
