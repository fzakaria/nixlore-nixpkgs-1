From: "Jason Odoom" <jasonodoom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPypi: Add customPath support for non-standard PyPI directory structures
Date: Tue, 20 Aug 2024 04:32:50 +0000
Message-ID: <335990.patch.219b55696ea1@nixpkgs.nixlore.dev>
In-Reply-To: <335990@nixpkgs.nixlore.dev>
References: <335990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335990/commits/219b55696ea1f0439ff601f20d3bd71f889cf89f
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpypi/default.nix | 96 ++++++++++++++++++------
 1 file changed, 74 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/fetchpypi/default.nix b/pkgs/build-support/fetchpypi/default.nix
index ebd277cd2bdf..75e0ac696a5b 100644
--- a/pkgs/build-support/fetchpypi/default.nix
+++ b/pkgs/build-support/fetchpypi/default.nix
@@ -1,28 +1,80 @@
 # `fetchPypi` function for fetching artifacts from PyPI.
-{ fetchurl
-, makeOverridable
+{
+  fetchurl,
+  makeOverridable,
+  lib,
 }:
 
 let
-  computeUrl = {format ? "setuptools", ... } @attrs: let
-    computeWheelUrl = {pname, version, dist ? "py2.py3", python ? "py2.py3", abi ? "none", platform ? "any"}:
-    # Fetch a wheel. By default we fetch an universal wheel.
-    # See https://www.python.org/dev/peps/pep-0427/#file-name-convention for details regarding the optional arguments.
-      "https://files.pythonhosted.org/packages/${dist}/${builtins.substring 0 1 pname}/${pname}/${pname}-${version}-${python}-${abi}-${platform}.whl";
+  computeUrl =
+    {
+      format ? "setuptools",
+      customPath ? null,
+      pname,
+      version,
+      dist ? "py2.py3",
+      python ? "py2.py3",
+      abi ? "none",
+      platform ? "any",
+      extension ? "tar.gz",
+    }:
+    let
+      computeWheelUrl =
+        {
+          pname,
+          version,
+          python,
+          abi,
+          platform,
+          customPath,
+        }:
+        let
+          # Use customPath if provided, otherwise default to pname-based path
+          pathPart = if customPath != null then customPath else "${builtins.substring 0 1 pname}/${pname}";
+        in
+        # Fetch a wheel. By default, we fetch a universal wheel.
+        # See https://www.python.org/dev/peps/pep-0427/#file-name-convention for details regarding the optional arguments.
+        "https://files.pythonhosted.org/packages/${pathPart}/${pname}-${version}-${python}-${abi}-${platform}.whl";
 
-    computeSourceUrl = {pname, version, extension ? "tar.gz"}:
-    # Fetch a source tarball.
-      "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${pname}-${version}.${extension}";
-
-    compute = (if format == "wheel" then computeWheelUrl
-      else if format == "setuptools" then computeSourceUrl
-      else throw "Unsupported format ${format}");
-
-  in compute (builtins.removeAttrs attrs ["format"]);
-
-in makeOverridable( {format ? "setuptools", sha256 ? "", hash ? "", ... } @attrs:
+      computeSourceUrl =
+        {
+          pname,
+          version,
+          extension,
+        }:
+        # Fetch a source tarball.
+        "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${pname}-${version}.${extension}";
+    in
+    if format == "wheel" then
+      computeWheelUrl {
+        inherit
+          pname
+          version
+          python
+          abi
+          platform
+          customPath
+          ;
+      }
+    else if format == "setuptools" then
+      computeSourceUrl { inherit pname version extension; }
+    else
+      throw "Unsupported format ${format}";
+in
+makeOverridable (
+  {
+    format ? "setuptools",
+    sha256 ? "",
+    hash ? "",
+    ...
+  }@attrs:
   let
-    url = computeUrl (builtins.removeAttrs attrs ["sha256" "hash"]) ;
-  in fetchurl {
-    inherit url sha256 hash;
-  })
+    url = computeUrl (
+      builtins.removeAttrs attrs [
+        "sha256"
+        "hash"
+      ]
+    );
+  in
+  fetchurl { inherit url sha256 hash; }
+)
