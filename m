From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.niaaml: add missing inputs
Date: Tue, 29 Oct 2024 15:48:08 +0000
Message-ID: <352133.patch.a7685de5b4e8@nixpkgs.nixlore.dev>
In-Reply-To: <352133@nixpkgs.nixlore.dev>
References: <352133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352133/commits/a7685de5b4e81dc747dff9b5b4237cbc627ec887
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niaaml/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/niaaml/default.nix b/pkgs/development/python-modules/niaaml/default.nix
index 30197c168339..e457b9c79b4c 100644
--- a/pkgs/development/python-modules/niaaml/default.nix
+++ b/pkgs/development/python-modules/niaaml/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  loguru,
   niapy,
   numpy,
   pandas,
@@ -10,6 +11,7 @@
   pythonOlder,
   scikit-learn,
   toml-adapt,
+  typer,
 }:
 
 buildPythonPackage rec {
@@ -34,10 +36,12 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    loguru
     niapy
     numpy
     pandas
     scikit-learn
+    typer
   ];
 
   # create scikit-learn and niapy deps version consistent
