From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apted: init at 1.0.3
Date: Sun, 29 Dec 2024 13:52:40 +0000
Message-ID: <277506.c2564732518@nixpkgs.nixlore.dev>
In-Reply-To: <277506@nixpkgs.nixlore.dev>
References: <277506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277506#issuecomment-2564732518
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using `pyproject = true` would be preferred
```diff
diff --git a/pkgs/development/python-modules/apted/default.nix b/pkgs/development/python-modules/apted/default.nix
index 9a5a9eb979a7..617b02719872 100644
--- a/pkgs/development/python-modules/apted/default.nix
+++ b/pkgs/development/python-modules/apted/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   unittestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "apted";
   version = "1.0.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JoaoFelipe";
@@ -17,6 +18,10 @@ buildPythonPackage rec {
     hash = "sha256-h8vJDC5TPpyhDxm1sHiXPegPB2eorEgyrNqzQOzSge8=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [ unittestCheckHook ];
 
   meta = with lib; {
```
