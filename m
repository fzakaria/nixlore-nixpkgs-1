From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.keep
Date: Tue, 05 Nov 2024 22:00:18 +0000
Message-ID: <353771.c2458230204@nixpkgs.nixlore.dev>
In-Reply-To: <353771@nixpkgs.nixlore.dev>
References: <353771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353771#issuecomment-2458230204
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/python-modules/keep/default.nix b/pkgs/development/python-modules/keep/default.nix
index 6023df467420..da6210bcb337 100644
--- a/pkgs/development/python-modules/keep/default.nix
+++ b/pkgs/development/python-modules/keep/default.nix
@@ -2,8 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  flit-core,
   pygithub,
-  terminaltables,
+  terminaltables3,
   click,
   requests,
 }:
@@ -11,17 +12,19 @@
 buildPythonPackage rec {
   pname = "keep";
   version = "2.11";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Brwvu/Zevr8sOE3KAwakDDzVMc2VoFxIb1orXAes2U0=";
+    hash = "sha256-Brwvu/Zevr8sOE3KAwakDDzVMc2VoFxIb1orXAes2U0=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ flit-core ];
+
+  dependencies = [
     click
     requests
-    terminaltables
+    terminaltables3
     pygithub
   ];
 ```

and then someone needs to package terminaltables3.
