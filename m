From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aspy-yaml: normalize folder & pname
Date: Fri, 19 Apr 2024 19:27:59 +0000
Message-ID: <305372.patch.08e76d601b6d@nixpkgs.nixlore.dev>
In-Reply-To: <305372@nixpkgs.nixlore.dev>
References: <305372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305372/commits/08e76d601b6d9a2c9b4f9b291ddb20ce7b036cf2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aspy-yaml/default.nix      | 24 +++++++++++++++++++
 .../python-modules/aspy.yaml/default.nix      | 23 ------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 25 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/python-modules/aspy-yaml/default.nix
 delete mode 100644 pkgs/development/python-modules/aspy.yaml/default.nix

diff --git a/pkgs/development/python-modules/aspy-yaml/default.nix b/pkgs/development/python-modules/aspy-yaml/default.nix
new file mode 100644
index 000000000000..732d19be0d10
--- /dev/null
+++ b/pkgs/development/python-modules/aspy-yaml/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, pyyaml }:
+
+buildPythonPackage rec {
+  pname = "aspy-yaml";
+  version = "1.3.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "aspy.yaml";
+    inherit version;
+    sha256 = "0i9z2jm2hjwdxdv4vw4kbs70h2ciz49rv8w73zbawb7z5qw45iz7";
+  };
+
+  propagatedBuildInputs = [ pyyaml ];
+
+  # Tests not included in PyPI tarball
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A few extensions to pyyaml";
+    homepage = "https://github.com/asottile/aspy.yaml";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/aspy.yaml/default.nix b/pkgs/development/python-modules/aspy.yaml/default.nix
deleted file mode 100644
index 09543479014e..000000000000
--- a/pkgs/development/python-modules/aspy.yaml/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pyyaml }:
-
-buildPythonPackage rec {
-  pname = "aspy.yaml";
-  version = "1.3.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0i9z2jm2hjwdxdv4vw4kbs70h2ciz49rv8w73zbawb7z5qw45iz7";
-  };
-
-  propagatedBuildInputs = [ pyyaml ];
-
-  # Tests not included in PyPI tarball
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A few extensions to pyyaml";
-    homepage = "https://github.com/asottile/aspy.yaml";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ccfa2087a5f..0ea3f73db742 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -815,7 +815,7 @@ self: super: with self; {
 
   aspy-refactor-imports = callPackage ../development/python-modules/aspy-refactor-imports { };
 
-  aspy-yaml = callPackage ../development/python-modules/aspy.yaml { };
+  aspy-yaml = callPackage ../development/python-modules/aspy-yaml { };
 
   assay = callPackage ../development/python-modules/assay { };
 
