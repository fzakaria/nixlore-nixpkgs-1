From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/72] cpython: remove deterministic uname and commit harder to patching uname uses
Date: Sun, 17 Mar 2024 07:48:54 +0000
Message-ID: <296581.patch.0caae9c64587@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/0caae9c64587213935f3f444fdb3083386665d6a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index e7e6aa252134..808fa01e18b2 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -13,7 +13,6 @@
 
 # runtime dependencies
 , bzip2
-, deterministic-uname
 , expat
 , libffi
 , libxcrypt
@@ -162,8 +161,6 @@ let
     pythonOnBuildForHost
   ] ++ optionals (stdenv.cc.isClang && (!stdenv.hostPlatform.useAndroidPrebuilt or false) && (enableLTO || enableOptimizations)) [
     stdenv.cc.cc.libllvm.out
-  ] ++ optionals stdenv.hostPlatform.isFreeBSD [
-    deterministic-uname
   ];
 
   buildInputs = lib.filter (p: p != null) ([
@@ -478,8 +475,8 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
   optionalString enableNoSemanticInterposition ''
     export CFLAGS_NODIST="-fno-semantic-interposition"
   '' + optionalString (stdenv.buildPlatform.isFreeBSD && stdenv.hostPlatform.isFreeBSD) ''
-    sed -E -i -e 's/uname -p/uname -m/g' -e 's/uname -r/echo/g' config.guess
-    sed -E -i -e 's/uname -p/uname -m/g' -e 's/uname -r/echo/g' configure
+    sed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' config.guess
+    sed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' configure
   '';
 
   setupHook = python-setup-hook sitePackages;
