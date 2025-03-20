From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.camelot: fix missing ghostscript
Date: Thu, 20 Mar 2025 21:30:27 +0000
Message-ID: <391671.patch.7c5d163edf0e@nixpkgs.nixlore.dev>
In-Reply-To: <391671@nixpkgs.nixlore.dev>
References: <391671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391671/commits/7c5d163edf0e61b9ef66ed60244592efd428008d
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While technically an optional dependency, this is effectively
required for many operations. See e.g.
https://github.com/NixOS/nixpkgs/issues/362939

It not only needs the Python library, but also the path to `gs` patched
in and it tricked into assuming that Ghostscript is available (because
it is but it thinks it is not).
---
 pkgs/development/python-modules/camelot/default.nix |  9 +++++++++
 .../python-modules/camelot/ghostscript.patch        | 13 +++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/camelot/ghostscript.patch

diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
index 8da55eb71540..5681d20453c8 100644
--- a/pkgs/development/python-modules/camelot/default.nix
+++ b/pkgs/development/python-modules/camelot/default.nix
@@ -9,6 +9,7 @@
   openpyxl,
   pandas,
   pdfminer-six,
+  pkgs,
   pypdf,
   setuptools,
   tabulate,
@@ -24,6 +25,14 @@ buildPythonPackage rec {
     hash = "sha256-l6fZBtaF5AWaSlSaY646UfCrcqPIJlV/hEPGWhGB3+Y=";
   };
 
+  patches = [ ./ghostscript.patch ];
+
+  postPatch = ''
+    substituteInPlace camelot/backends/ghostscript_backend.py \
+      --replace-fail 'find_library("gs")' '""' \
+      --replace-fail '@ghostscript@' ${lib.getExe pkgs.ghostscript_headless}
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/camelot/ghostscript.patch b/pkgs/development/python-modules/camelot/ghostscript.patch
new file mode 100644
index 000000000000..b7bc7ba7bfaa
--- /dev/null
+++ b/pkgs/development/python-modules/camelot/ghostscript.patch
@@ -0,0 +1,13 @@
+diff --git a/camelot/backends/ghostscript_backend.py b/camelot/backends/ghostscript_backend.py
+index 1de7da1..1179e87 100644
+--- a/camelot/backends/ghostscript_backend.py
++++ b/camelot/backends/ghostscript_backend.py
+@@ -36,7 +36,7 @@ def convert(self, pdf_path, png_path, resolution=300):
+         import ghostscript
+ 
+         gs_command = [
+-            "gs",
++            "@ghostscript@",
+             "-q",
+             "-sDEVICE=png16m",
+             "-o",
