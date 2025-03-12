From: "0xTheFr34k" <0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Wed, 12 Mar 2025 16:39:57 +0000
Message-ID: <389092.c2718485948@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#issuecomment-2718485948
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have made this changes i think everything now as excepted

```diff
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -1,57 +1,59 @@
 {
   fetchPypi,
   lib,
-  python3,
+  python3Packages,
   xorg,
 }:
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "exegol";
   version = "4.3.10";
   pyproject = true;
 
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
+  };
+
+  build-system = with python3Packages; [ pdm-backend ];
+
   pythonRelaxDeps = [
     "rich"
   ];
 
-  nativeBuildInputs = with python3.pkgs; [ pdm-backend ];
-
-  propagatedBuildInputs =
-    with python3.pkgs;
+  dependencies =
+    with python3Packages;
     [
       pyyaml
       gitpython
       docker
       requests
       rich
       argcomplete
       tzlocal
     ]
     ++ [ xorg.xhost ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
-  };
-
   doCheck = true;
 
+  pythonImportsCheck = [ "exegol" ];
+
   meta = with lib; {
     description = "Fully featured and community-driven hacking environment";
     longDescription = ''
       Exegol is a community-driven hacking environment, powerful and yet
       simple enough to be used by anyone in day to day engagements. Exegol is
       the best solution to deploy powerful hacking environments securely,
       easily, professionally. Exegol fits pentesters, CTF players, bug bounty
       hunters, researchers, beginners and advanced users, defenders, from
       stylish macOS users and corporate Windows pros to UNIX-like power users.
     '';
     homepage = "https://github.com/ThePorgs/Exegol";
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     mainProgram = "exegol";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       _0b11stan
       charB66
     ];
   };
 }

```
