From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ddgs: init at 9.0.2
Date: Wed, 09 Jul 2025 08:59:07 +0000
Message-ID: <423657.c3051776653@nixpkgs.nixlore.dev>
In-Reply-To: <423657@nixpkgs.nixlore.dev>
References: <423657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423657#issuecomment-3051776653
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package uses pytest for the unittests, but almost all the tests require an internet connection...

The only one that does not require it is the version one. I think it is redundant based on the nixos test.

```diff
diff --git i/pkgs/development/python-modules/ddgs/default.nix w/pkgs/development/python-modules/ddgs/default.nix
index c755c0e45f27..9713f1a468d3 100644
--- i/pkgs/development/python-modules/ddgs/default.nix
+++ w/pkgs/development/python-modules/ddgs/default.nix
@@ -7,6 +7,8 @@
   primp,
   lxml,
   versionCheckHook,
+  pytestCheckHook,
+  pytest-dependency,
 }:

 buildPythonPackage rec {
@@ -29,7 +31,13 @@ buildPythonPackage rec {
     lxml
   ];

-  nativeCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = [
+    versionCheckHook
+    pytestCheckHook
+    pytest-dependency
+  ];
+  enabledTests = [ "test_version_command" ];
+
   versionCheckProgramArg = "version";

   pythonImportsCheck = [ "ddgs" ];
```
