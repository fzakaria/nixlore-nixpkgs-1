From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy2Packages.python-socketio-v4: fix the eval
Date: Sat, 31 Aug 2024 10:25:47 +0000
Message-ID: <338597.patch.b3d02334f6b0@nixpkgs.nixlore.dev>
In-Reply-To: <338597@nixpkgs.nixlore.dev>
References: <338597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338597/commits/b3d02334f6b035c1c6e016a5b1306ff99a64ef25
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix-instantiate -A pypy2Packages.python-socketio-v4 --show-trace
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

       … while evaluating derivation 'pypy2.7-python-socketio-v4-4.6.1'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'optional-dependencies' of derivation 'pypy2.7-python-socketio-v4-4.6.1'
         at pkgs/development/python-modules/python-socketio-v4/default.nix:31:3:
           30|
           31|   optional-dependencies = {
             |   ^
           32|     client = [

       error: cannot coerce a set to a string: { asyncio_client = «thunk»; client = «thunk»; }

https://github.com/NixOS/nixpkgs/pull/335112#issuecomment-2322364846 suggests that "The Python 2 version of buildPythonPackage doesn't support optional-dependencies outside of passthru."

Added `passthru` explicitly.
---
 pkgs/development/python-modules/python-socketio-v4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-socketio-v4/default.nix b/pkgs/development/python-modules/python-socketio-v4/default.nix
index 3f2e17685581..d21d073a6ba9 100644
--- a/pkgs/development/python-modules/python-socketio-v4/default.nix
+++ b/pkgs/development/python-modules/python-socketio-v4/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     six
   ];
 
-  optional-dependencies = {
+  passthru.optional-dependencies = {
     client = [
       requests
       websocket-client
