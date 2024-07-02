From: "Moritz Vogel" <moritzv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: fix PermissionError when using sops-nix
Date: Tue, 02 Jul 2024 13:04:42 +0000
Message-ID: <324034.patch.8199193d3984@nixpkgs.nixlore.dev>
In-Reply-To: <324034@nixpkgs.nixlore.dev>
References: <324034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324034/commits/8199193d3984962f699e70ca4104fbb6d614a029
X-GitHub-Login: Birdy2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts a commit from mealie that is meant to load secrets from
`/run/secrets` when using docker. However, sops-nix also uses this
directory for secrets. Because the permissions are different than what
mealie expects, it refuses to start.
---
 pkgs/by-name/me/mealie/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 6646a8ec0980..35d425a5070d 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -5,6 +5,7 @@
 , nixosTests
 , python3Packages
 , stdenv
+, fetchpatch
 , writeShellScript
 }:
 
@@ -37,6 +38,15 @@ in pythonpkgs.buildPythonPackage rec {
   inherit version src;
   pyproject = true;
 
+  patches = [
+    # fix PermissionError on "/run/secrets" with sops-nix
+    (fetchpatch {
+      url = "https://github.com/mealie-recipes/mealie/commit/445754c5d844ccf098f3678bc4f3cc9642bdaad6.patch";
+      hash = "sha256-ZdATmSYxhGSjoyrni+b5b8a30xQPlUeyp3VAc8OBmDY=";
+      revert = true;
+    })
+  ];
+
   nativeBuildInputs = [
     pythonpkgs.poetry-core
     pythonpkgs.pythonRelaxDepsHook
