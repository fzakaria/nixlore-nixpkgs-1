From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.biopython: 1.83 -> 1.85
Date: Sun, 19 Jan 2025 17:00:57 +0000
Message-ID: <375110.patch.0d6a003c489d@nixpkgs.nixlore.dev>
In-Reply-To: <375110@nixpkgs.nixlore.dev>
References: <375110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375110/commits/0d6a003c489de7231f11a6af9af848ddcf6bd99b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/biopython/biopython/releases/tag/biopython-185
---
 .../biopython/close_parser_on_time.patch       | 18 ------------------
 .../python-modules/biopython/default.nix       | 10 ++--------
 2 files changed, 2 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/python-modules/biopython/close_parser_on_time.patch

diff --git a/pkgs/development/python-modules/biopython/close_parser_on_time.patch b/pkgs/development/python-modules/biopython/close_parser_on_time.patch
deleted file mode 100644
index 05d22e22ed9e..000000000000
--- a/pkgs/development/python-modules/biopython/close_parser_on_time.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/Bio/SeqIO/SeqXmlIO.py b/Bio/SeqIO/SeqXmlIO.py
-index 8fe75ebb728..6758317d05f 100644
---- a/Bio/SeqIO/SeqXmlIO.py
-+++ b/Bio/SeqIO/SeqXmlIO.py
-@@ -498,11 +498,12 @@ def iterate(self, handle):
-             if not text:
-                 break
-             parser.feed(text)
-+        # Closing the parser ensures that all XML data fed into it are processed
-+        parser.close()
-         # We have reached the end of the XML file;
-         # send out the remaining records
-         yield from records
-         records.clear()
--        parser.close()
- 
- 
- class SeqXmlWriter(SequenceWriter):
diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
index 051f66845dec..e4fbe51cbb5d 100644
--- a/pkgs/development/python-modules/biopython/default.nix
+++ b/pkgs/development/python-modules/biopython/default.nix
@@ -9,22 +9,16 @@
 
 buildPythonPackage rec {
   pname = "biopython";
-  version = "1.83";
+  version = "1.85";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-eOa/t43mMDQDev01/nfLbgqeW2Jwa+z3in2SKxbtg/c=";
+    hash = "sha256-Xa+rdAWd5OePSfa1aE7drm585G8Jz6BZwdEznoseoKY=";
   };
 
-  patches = [
-    # cherry-picked from https://github.com/biopython/biopython/commit/3f9bda7ef44f533dadbaa0de29ac21929bc0b2f1
-    # fixes SeqXMLIO parser to process all data. remove on next update
-    ./close_parser_on_time.patch
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
