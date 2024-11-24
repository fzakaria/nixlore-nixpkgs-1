From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sun, 24 Nov 2024 13:42:31 +0000
Message-ID: <354823.c2496010403@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2496010403
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @octvs I had force-pushed some (mostly cosmetic) changes to your branch.

I've received an e-mail about that force-push, but I couldn't manage my way
around GitHub well enough to see any changes.

> In your last-push you got rid of those changes.

Yeah I also force-pushed for @natsukium's feedback, without the knowledge of
your changes, so they got lost. Sorry.

As far as GitHub UI lets me see those changes [1], I will try to recover them.

```diff
diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
index 462090a9fd51..87628f6d2cb6 100644
--- a/pkgs/development/python-modules/arxiv/default.nix
+++ b/pkgs/development/python-modules/arxiv/default.nix
@@ -2,11 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   feedparser,
+  requests,
+
+  # tests
   mock,
   pytestCheckHook,
-  requests,
-  setuptools,
 }:
 buildPythonPackage rec {
   pname = "arxiv";
```

I haven't encountered these comments on inputs before, but if it is
required/requested I will add them.

```diff
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 135ad8498cd3..ed4045e381cf 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   arxiv,
   beautifulsoup4,
   bibtexparser,
@@ -9,7 +8,6 @@
   click,
   colorama,
   configparser,
-  docutils,
   dominate,
   fetchFromGitHub,
   filetype,
@@ -28,11 +26,14 @@
   pythonOlder,
   pyyaml,
   requests,
-  sphinx,
-  sphinx-click,
   stevedore,
   typing-extensions,
   whoosh,
+
+  # tests
+  docutils,
+  sphinx,
+  sphinx-click,
 }:
 buildPythonPackage rec {
   pname = "papis";
```

`stdenv` is needed on L103 [2]. Either your local repo is outdated or GitHub is
messing with the information. 

So the resulting patch looks like this

```diff
diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
index 462090a9fd51..87628f6d2cb6 100644
--- a/pkgs/development/python-modules/arxiv/default.nix
+++ b/pkgs/development/python-modules/arxiv/default.nix
@@ -2,11 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   feedparser,
+  requests,
+
+  # tests
   mock,
   pytestCheckHook,
-  requests,
-  setuptools,
 }:
 buildPythonPackage rec {
   pname = "arxiv";
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 135ad8498cd3..145920bf28c8 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -9,7 +9,6 @@
   click,
   colorama,
   configparser,
-  docutils,
   dominate,
   fetchFromGitHub,
   filetype,
@@ -28,11 +27,14 @@
   pythonOlder,
   pyyaml,
   requests,
-  sphinx,
-  sphinx-click,
   stevedore,
   typing-extensions,
   whoosh,
+
+  # tests
+  docutils,
+  sphinx,
+  sphinx-click,
 }:
 buildPythonPackage rec {
   pname = "papis";
@@ -85,8 +87,11 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
-    pytestCheckHook
+    docutils
     git
+    pytestCheckHook
+    sphinx
+    sphinx-click
   ];
 
   preCheck = ''
```

Let me know if you want me to push them.

[1]: https://github.com/NixOS/nixpkgs/compare/fa2e3e50733ff191cb1ef0cd4773e652a3be9973..6f5cdeb728689ff87fbe7cbaaf271bda1d0b4e9a?diff=unified&w=
[2]: https://github.com/NixOS/nixpkgs/blob/11faa20dff7862100b92d8bb6eabdc9aef18b21d/pkgs/development/python-modules/papis/default.nix#L103
