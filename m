From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/45] python3Packages.libfcrypto-python: init at 20240414
Date: Mon, 29 Apr 2024 12:59:33 +0000
Message-ID: <307751.patch.b219cf64e1fc@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/b219cf64e1fccdab5999648beade04e545854f9f
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfcrypto-python/default.nix             | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfcrypto-python/default.nix

diff --git a/pkgs/development/python-modules/libfcrypto-python/default.nix b/pkgs/development/python-modules/libfcrypto-python/default.nix
new file mode 100644
index 000000000000..821cc69e248c
--- /dev/null
+++ b/pkgs/development/python-modules/libfcrypto-python/default.nix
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
+  pname = "libfcrypto-python";
+  version = "20240414";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-I7UKtc4+ELoijGzGpFHxrBml1MesRxRQ2/BC35bZ4AQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfcrypto" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfcrypto/releases/tag/${version}";
+    description = "Python bindings module for libfcrypto";
+    downloadPage = "https://github.com/libyal/libfcrypto/releases";
+    homepage = "https://github.com/libyal/libfcrypto";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4af2cdfb2898..4dad43f1aea8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6624,6 +6624,8 @@ self: super: with self; {
 
   libewf-python = callPackage ../development/python-modules/libewf-python { };
 
+  libfcrypto-python = callPackage ../development/python-modules/libfcrypto-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
