From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python311Packages.tqdm: patch cli argument injection (#312318)
Date: Mon, 10 Jun 2024 10:26:34 +0000
Message-ID: <318756.patch.27407e5e62b4@nixpkgs.nixlore.dev>
In-Reply-To: <318756@nixpkgs.nixlore.dev>
References: <318756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318756/commits/27407e5e62b4e272ee23c427fa5c752508064263
X-GitHub-Login: thillux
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
