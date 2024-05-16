From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.tqdm: patch cli argument injection
Date: Thu, 16 May 2024 23:44:47 +0000
Message-ID: <312318.patch.d7b07bd765c8@nixpkgs.nixlore.dev>
In-Reply-To: <312318@nixpkgs.nixlore.dev>
References: <312318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312318/commits/d7b07bd765c809d517a912362616d1ee8cfcc60e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-g7vv-2v7x-gj9p

Fixes: CVE-2024-34062
---
 pkgs/development/python-modules/tqdm/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
index 640e62212081..70bf82b60ac7 100644
--- a/pkgs/development/python-modules/tqdm/default.nix
+++ b/pkgs/development/python-modules/tqdm/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , setuptools
 , setuptools-scm
 , wheel
@@ -24,6 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-2I5lH5242FUaYlVtPP+eMDQnTKXWbpMZfPJJDi3Lacc=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/advisories/GHSA-g7vv-2v7x-gj9p
+      name = "CVE-2024-34062.patch";
+      url = "https://github.com/tqdm/tqdm/commit/4e613f84ed2ae029559f539464df83fa91feb316.patch";
+      hash = "sha256-4HgLKlJfbLDQO81vNJG4SwsEUMc3dr6E9KE/i34OYF8=";
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools
     setuptools-scm
