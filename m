From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.py-scrypt: rename from py_scrypt
Date: Sun, 07 Jan 2024 11:42:43 +0000
Message-ID: <279350.patch.1539ae7dab0c@nixpkgs.nixlore.dev>
In-Reply-To: <279350@nixpkgs.nixlore.dev>
References: <279350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279350/commits/1539ae7dab0c741a2492a02bd2c2c5c6b1900a66
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/ltc.nix       |  2 +-
 .../python-modules/py-scrypt/default.nix      | 26 +++++++++++++++++++
 .../python-modules/py_scrypt/default.nix      | 25 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 29 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/py-scrypt/default.nix
 delete mode 100644 pkgs/development/python-modules/py_scrypt/default.nix

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index ed573d1322d5..83738fd18149 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -65,7 +65,7 @@ python3.pkgs.buildPythonApplication {
     matplotlib
     pbkdf2
     protobuf
-    py_scrypt
+    py-scrypt
     pysocks
     qrcode
     requests
diff --git a/pkgs/development/python-modules/py-scrypt/default.nix b/pkgs/development/python-modules/py-scrypt/default.nix
new file mode 100644
index 000000000000..5525c62b4e16
--- /dev/null
+++ b/pkgs/development/python-modules/py-scrypt/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, openssl
+}:
+
+buildPythonPackage rec {
+  pname = "py-scrypt";
+  version = "0.8.20";
+
+  src = fetchPypi {
+    pname = "scrypt";
+    inherit version;
+    hash = "sha256-DSJsHGdE+y4wizkUEGabHfXP6CY3/8te1Im/grLS63g=";
+  };
+
+  buildInputs = [ openssl ];
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Bindings for scrypt key derivation function library";
+    homepage = "https://pypi.python.org/pypi/scrypt";
+    maintainers = [];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/development/python-modules/py_scrypt/default.nix b/pkgs/development/python-modules/py_scrypt/default.nix
deleted file mode 100644
index 5ecedd0d4c5c..000000000000
--- a/pkgs/development/python-modules/py_scrypt/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, openssl
-}:
-
-buildPythonPackage rec {
-  pname = "scrypt";
-  version = "0.8.20";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-DSJsHGdE+y4wizkUEGabHfXP6CY3/8te1Im/grLS63g=";
-  };
-
-  buildInputs = [ openssl ];
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Bindings for scrypt key derivation function library";
-    homepage = "https://pypi.python.org/pypi/scrypt";
-    maintainers = [];
-    license = licenses.bsd2;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 55637f24f480..d27d5e3721c2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -349,6 +349,7 @@ mapAliases ({
   Pyro5 = pyro5; # added 2023-02-19
   PyRSS2Gen = pyrss2gen; # added 2023-02-19
   pyruckus = throw "pyruckus has been removed, it was deprecrated in favor of aioruckus."; # added 2023-09-07
+  py_scrypt = py-scrypt; # added 2024-01-07
   pysha3 = throw "pysha3 has been removed, use safe-pysha3 instead"; # added 2023-05-20
   pysmart-smartx = pysmart; # added 2021-10-22
   pySmartDL = pysmartdl; # added 2023-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6036bfd2fd3d..03a015b82715 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11135,7 +11135,7 @@ self: super: with self; {
 
   pyscreeze = callPackage ../development/python-modules/pyscreeze { };
 
-  py_scrypt = callPackage ../development/python-modules/py_scrypt { };
+  py-scrypt = callPackage ../development/python-modules/py-scrypt { };
 
   pyscrypt = callPackage ../development/python-modules/pyscrypt { };
 
