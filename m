From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/45] python3Packages.libsmraw-python: init at 20240310
Date: Mon, 29 Apr 2024 12:59:54 +0000
Message-ID: <307751.patch.c29ca4207c45@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/c29ca4207c45e9bc24cd667902db5887587c401f
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libsmraw-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsmraw-python/default.nix

diff --git a/pkgs/development/python-modules/libsmraw-python/default.nix b/pkgs/development/python-modules/libsmraw-python/default.nix
new file mode 100644
index 000000000000..7fd5e11f6875
--- /dev/null
+++ b/pkgs/development/python-modules/libsmraw-python/default.nix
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
+  pname = "libsmraw-python";
+  version = "20240310";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-m51g5B1c5dn2rSatMjWaztVqFSqQTiolAjvMbauVHkM=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pysmraw" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libsmraw/releases/tag/${version}";
+    description = "Python bindings module for libsmraw";
+    downloadPage = "https://github.com/libyal/libsmraw/releases";
+    homepage = "https://github.com/libyal/libsmraw";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee206fcbdd75..3934b082825a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6784,6 +6784,8 @@ self: super: with self; {
 
   libsmdev-python = callPackage ../development/python-modules/libsmdev-python { };
 
+  libsmraw-python = callPackage ../development/python-modules/libsmraw-python { };
+
   libsoundtouch = callPackage ../development/python-modules/libsoundtouch { };
 
   libthumbor = callPackage ../development/python-modules/libthumbor { };
