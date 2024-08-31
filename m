From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy27Packages.incremental: fix the eval
Date: Sat, 31 Aug 2024 06:44:34 +0000
Message-ID: <338559.patch.51657f586b19@nixpkgs.nixlore.dev>
In-Reply-To: <338559@nixpkgs.nixlore.dev>
References: <338559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338559/commits/51657f586b19aef8f21838bd047cc900899bafd9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix-instantiate -A pypy27Packages.incremental
    error:
       … while evaluating the attribute 'drvPath'
         at lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'
         at lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { scripts = «thunk»; }

https://github.com/NixOS/nixpkgs/pull/335112#issuecomment-2322364846
suggests that "The Python 2 version of buildPythonPackage doesn't support
optional-dependencies outside of passthru."

Added `passthru` explicitly.
---
 pkgs/development/python-modules/incremental/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/incremental/default.nix b/pkgs/development/python-modules/incremental/default.nix
index e64c5275d5d6..f377568710dd 100644
--- a/pkgs/development/python-modules/incremental/default.nix
+++ b/pkgs/development/python-modules/incremental/default.nix
@@ -28,7 +28,7 @@ let
 
     dependencies = [ setuptools ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
-    optional-dependencies = {
+    passthru.optional-dependencies = {
       scripts = [ click ];
     };
 
