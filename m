From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ipy: normalize pname and folder
Date: Sun, 10 Mar 2024 19:15:19 +0000
Message-ID: <294794.patch.2383e873f915@nixpkgs.nixlore.dev>
In-Reply-To: <294794@nixpkgs.nixlore.dev>
References: <294794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294794/commits/2383e873f915088bb53a79576b1d555cc558f0de
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/IPy/default.nix            | 25 ------------------
 .../python-modules/ipy/default.nix            | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 27 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/python-modules/IPy/default.nix
 create mode 100644 pkgs/development/python-modules/ipy/default.nix

diff --git a/pkgs/development/python-modules/IPy/default.nix b/pkgs/development/python-modules/IPy/default.nix
deleted file mode 100644
index f8291ee8ac5b..000000000000
--- a/pkgs/development/python-modules/IPy/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, nose }:
-
-buildPythonPackage rec {
-  pname = "IPy";
-  version = "1.01";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "edeca741dea2d54aca568fa23740288c3fe86c0f3ea700344571e9ef14a7cc1a";
-  };
-
-  nativeCheckInputs = [ nose ];
-
-  checkPhase = ''
-    nosetests -e fuzz
-  '';
-
-  meta = with lib; {
-    description = "Class and tools for handling of IPv4 and IPv6 addresses and networks";
-    homepage = "https://github.com/autocracy/python-ipy";
-    license = licenses.bsdOriginal;
-    maintainers = with maintainers; [ y0no ];
-  };
-}
diff --git a/pkgs/development/python-modules/ipy/default.nix b/pkgs/development/python-modules/ipy/default.nix
new file mode 100644
index 000000000000..8a2f64ce3638
--- /dev/null
+++ b/pkgs/development/python-modules/ipy/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, nose }:
+
+buildPythonPackage rec {
+  pname = "ipy";
+  version = "1.01";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "IPy";
+    inherit version;
+    sha256 = "edeca741dea2d54aca568fa23740288c3fe86c0f3ea700344571e9ef14a7cc1a";
+  };
+
+  nativeCheckInputs = [ nose ];
+
+  checkPhase = ''
+    nosetests -e fuzz
+  '';
+
+  meta = with lib; {
+    description = "Class and tools for handling of IPv4 and IPv6 addresses and networks";
+    homepage = "https://github.com/autocracy/python-ipy";
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ y0no ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35757d65166e..1bdf545f9b26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5742,7 +5742,7 @@ self: super: with self; {
 
   ipwhois = callPackage ../development/python-modules/ipwhois { };
 
-  ipy = callPackage ../development/python-modules/IPy { };
+  ipy = callPackage ../development/python-modules/ipy { };
 
   ipycanvas = callPackage ../development/python-modules/ipycanvas { };
 
