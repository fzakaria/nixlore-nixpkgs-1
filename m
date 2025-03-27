From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.unstructured: 0.16.15 -> 0.17.2
Date: Thu, 27 Mar 2025 16:15:31 +0000
Message-ID: <393767.patch.5da7dac8b61a@nixpkgs.nixlore.dev>
In-Reply-To: <393767@nixpkgs.nixlore.dev>
References: <393767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393767/commits/5da7dac8b61a073d8009d2b95d36c8675b2f0310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Unstructured-IO/unstructured/compare/refs/tags/0.16.15...0.17.2

Changelog: https://github.com/Unstructured-IO/unstructured/blob/0.17.2/CHANGELOG.md
---
 .../python-modules/unstructured/default.nix   | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index eac7e5e04224..fb11ac599003 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # core networking and async dependencies
   anyio,
   backoff,
@@ -30,9 +33,9 @@
   olefile,
   orderly-set,
   python-dateutil,
-  # python-iso639,
+  python-iso639,
   python-magic,
-  # python-oxmsg,
+  python-oxmsg,
   rapidfuzz,
   regex,
   soupsieve,
@@ -65,7 +68,7 @@
   pypandoc,
   pypdf,
   python-docx,
-  # unstructured-client,
+  unstructured-client,
   # unstructured-pytesseract,
   # optional dependencies
   # csv
@@ -113,21 +116,23 @@
   grpcio,
 }:
 let
-  version = "0.16.15";
+  version = "0.17.2";
 in
 buildPythonPackage {
   pname = "unstructured";
   inherit version;
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Unstructured-IO";
     repo = "unstructured";
     tag = version;
-    hash = "sha256-Wp51LOgM/zE81324Qzu83XGupUMAzz2wn+COmNq95H8=";
+    hash = "sha256-DbNfhJzpPJObACWSc2r16kjIE2X/CrOCiT7fdgGNwIg=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     # Base dependencies
     anyio
     backoff
@@ -163,9 +168,9 @@ buildPythonPackage {
     pycparser
     pypdf
     python-dateutil
-    # python-iso639
+    python-iso639
     python-magic
-    # python-oxmsg
+    python-oxmsg
     rapidfuzz
     regex
     requests
@@ -176,7 +181,7 @@ buildPythonPackage {
     tqdm
     typing-extensions
     typing-inspect
-    # unstructured-client
+    unstructured-client
     urllib3
     webencodings
     wrapt
