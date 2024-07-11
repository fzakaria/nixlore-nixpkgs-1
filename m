From: "Valentin Chassignol" <valentin.chassignol@infomaniak.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.doc8: fix build by pinning docutils to 0.20.x
Date: Thu, 11 Jul 2024 10:41:51 +0000
Message-ID: <326279.patch.0cace3a3589b@nixpkgs.nixlore.dev>
In-Reply-To: <326279@nixpkgs.nixlore.dev>
References: <326279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326279/commits/0cace3a3589bf3befe64a7d89cfb0af0072b1f7b
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doc8/default.nix           |  4 +-
 .../python-modules/docutils/v0_20_x.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 45 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/docutils/v0_20_x.nix

diff --git a/pkgs/development/python-modules/doc8/default.nix b/pkgs/development/python-modules/doc8/default.nix
index bd47412044f6..c978e0d94e2c 100644
--- a/pkgs/development/python-modules/doc8/default.nix
+++ b/pkgs/development/python-modules/doc8/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   chardet,
-  docutils,
+  docutils_0_20_x,
   fetchpatch,
   fetchPypi,
   pbr,
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   buildInputs = [ pbr ];
 
   propagatedBuildInputs = [
-    docutils
+    docutils_0_20_x
     chardet
     stevedore
     restructuredtext-lint
diff --git a/pkgs/development/python-modules/docutils/v0_20_x.nix b/pkgs/development/python-modules/docutils/v0_20_x.nix
new file mode 100644
index 000000000000..136f679fcf6e
--- /dev/null
+++ b/pkgs/development/python-modules/docutils/v0_20_x.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, lib
+, fetchPypi
+, buildPythonPackage
+, python
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "docutils";
+  version = "0.20.1";
+
+  disabled = pythonOlder "3.7";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8IpOJ2w6FYOobc4+NKuj/gTQK7ot1R7RYQYkToqSPjs=";
+  };
+
+  # Only Darwin needs LANG, but we could set it in general.
+  # It's done here conditionally to prevent mass-rebuilds.
+  checkPhase = lib.optionalString stdenv.isDarwin ''LANG="en_US.UTF-8" LC_ALL="en_US.UTF-8" '' + ''
+    ${python.interpreter} test/alltests.py
+  '';
+
+  # Create symlinks lacking a ".py" suffix, many programs depend on these names
+  postFixup = ''
+    for f in $out/bin/*.py; do
+      ln -s $(basename $f) $out/bin/$(basename $f .py)
+    done
+  '';
+
+  meta = with lib; {
+    description = "Python Documentation Utilities";
+    homepage = "http://docutils.sourceforge.net/";
+    license = with licenses; [ publicDomain bsd2 psfl gpl3Plus ];
+    maintainers = with maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aebbf0c62f8c..4e502fba0c41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3541,6 +3541,8 @@ self: super: with self; {
 
   docutils = callPackage ../development/python-modules/docutils { };
 
+  docutils_0_20_x = callPackage ../development/python-modules/docutils/v0_20_x.nix { };
+
   docx2python = callPackage ../development/python-modules/docx2python { };
 
   docx2txt = callPackage ../development/python-modules/docx2txt { };
