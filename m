From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy2Packages.python-engineio-v3: fix the eval
Date: Sat, 31 Aug 2024 10:19:44 +0000
Message-ID: <338596.patch.03fe64e3c0d9@nixpkgs.nixlore.dev>
In-Reply-To: <338596@nixpkgs.nixlore.dev>
References: <338596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338596/commits/03fe64e3c0d9bd64a17a24311d269d347f1d0118
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix-instantiate -A pypy2Packages.python-engineio-v3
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

       error: cannot coerce a set to a string: { asyncio_client = «thunk»; client = «thunk»; }

https://github.com/NixOS/nixpkgs/pull/335112#issuecomment-2322364846 suggests that "The Python 2 version of buildPythonPackage doesn't support optional-dependencies outside of passthru."

Added `passthru` explicitly.
---
 pkgs/development/python-modules/python-engineio-v3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-engineio-v3/default.nix b/pkgs/development/python-modules/python-engineio-v3/default.nix
index 65d755b43551..cc93c7768b6b 100644
--- a/pkgs/development/python-modules/python-engineio-v3/default.nix
+++ b/pkgs/development/python-modules/python-engineio-v3/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   dependencies = [ six ];
 
-  optional-dependencies = {
+  passthru.optional-dependencies = {
     client = [
       requests
       websocket-client
