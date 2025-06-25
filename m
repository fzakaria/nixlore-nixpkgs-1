From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: disable failing tests
Date: Wed, 25 Jun 2025 11:00:54 +0000
Message-ID: <419520.c3004358407@nixpkgs.nixlore.dev>
In-Reply-To: <419520@nixpkgs.nixlore.dev>
References: <419520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419520#issuecomment-3004358407
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diff should do the trick:
```
diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 36c2e7e478eb..6a3fa69b7599 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -8,6 +8,10 @@
   setuptools,
 }:

+# uses libxml 5.13.8 as a dependency due to #418689
+let
+  libxml5138 = import(fetchTarball "https://github.com/NixOS/nixpkgs/archive/5395fb3ab3f97b9b7abca147249fa2e8ed27b192.tar.gz") {};
+in
 buildPythonPackage rec {
   pname = "lxml-html-clean";
   version = "0.4.2";
@@ -24,7 +28,9 @@ buildPythonPackage rec {

   build-system = [ setuptools ];

-  dependencies = [ lxml ];
+  dependencies = [
+    (lxml.override {libxml2 = libxml5138.libxml2;})
+  ];

   nativeCheckInputs = [ unittestCheckHook ];
```
UPD:

! Please note, that this diff could be applied to the default.nix from master !

At least:
```
Running phase: unittestCheckPhase
Executing unittestCheckPhase
unittest flags: ''
..............s.............
----------------------------------------------------------------------
Ran 28 tests in 0.003s

OK (skipped=1)
Finished executing unittestCheckPhase
/nix/store/b1c9qfbl9j2i4z7mvdln4hn04yfah65b-python3.13-lxml-html-clean-0.4.2
```
