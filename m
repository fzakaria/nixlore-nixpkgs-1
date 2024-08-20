From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] cbeams: migrate to pkgs/by-name, modernize
Date: Tue, 20 Aug 2024 20:17:55 +0000
Message-ID: <336152.patch.e414edaa0d14@nixpkgs.nixlore.dev>
In-Reply-To: <336152@nixpkgs.nixlore.dev>
References: <336152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336152/commits/e414edaa0d145f6207d17bad98f51b66e78b3854
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbeams/package.nix | 26 ++++++++++++++++++++++++++
 pkgs/misc/cbeams/default.nix       | 26 --------------------------
 pkgs/top-level/python-packages.nix |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/cb/cbeams/package.nix
 delete mode 100644 pkgs/misc/cbeams/default.nix

diff --git a/pkgs/by-name/cb/cbeams/package.nix b/pkgs/by-name/cb/cbeams/package.nix
new file mode 100644
index 000000000000..fe2463dbc36c
--- /dev/null
+++ b/pkgs/by-name/cb/cbeams/package.nix
@@ -0,0 +1,26 @@
+{ lib, python3Packages, fetchPypi }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cbeams";
+  version = "1.0.3";
+  disabled = !python3Packages.isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1agcjg6kmcyvk834xd2j60mi349qi9iw3dc2vwpd7pqwq1daq3gi";
+  };
+
+  postPatch = ''
+    substituteInPlace cbeams/terminal.py \
+      --replace-fail "blessings" "blessed"
+  '';
+
+  propagatedBuildInputs = with python3Packages; [ blessed docopt ];
+
+  meta = with lib; {
+    homepage = "https://github.com/tartley/cbeams";
+    description = "Command-line program to draw animated colored circles in the terminal";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ oxzi ];
+  };
+}
diff --git a/pkgs/misc/cbeams/default.nix b/pkgs/misc/cbeams/default.nix
deleted file mode 100644
index 2c473bdf3b03..000000000000
--- a/pkgs/misc/cbeams/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, buildPythonApplication, fetchPypi, isPy3k, blessed, docopt }:
-
-buildPythonApplication rec {
-  pname = "cbeams";
-  version = "1.0.3";
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1agcjg6kmcyvk834xd2j60mi349qi9iw3dc2vwpd7pqwq1daq3gi";
-  };
-
-  postPatch = ''
-    substituteInPlace cbeams/terminal.py \
-      --replace-fail "blessings" "blessed"
-  '';
-
-  propagatedBuildInputs = [ blessed docopt ];
-
-  meta = with lib; {
-    homepage = "https://github.com/tartley/cbeams";
-    description = "Command-line program to draw animated colored circles in the terminal";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ oxzi ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1299e5f1ded..1e4b8d33d017 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2027,8 +2027,6 @@ self: super: with self; {
 
   cattrs = callPackage ../development/python-modules/cattrs { };
 
-  cbeams = callPackage ../misc/cbeams { };
-
   cbor2 = callPackage ../development/python-modules/cbor2 { };
 
   cbor = callPackage ../development/python-modules/cbor { };
