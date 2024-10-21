From: "SomeoneSerge" <else+aalto@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenvAdapters: rewrite in terms of extendMkDerivationArgs
Date: Mon, 21 Oct 2024 21:28:31 +0000
Message-ID: <350350.patch.3a78ad640d18@nixpkgs.nixlore.dev>
In-Reply-To: <350350@nixpkgs.nixlore.dev>
References: <350350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350350/commits/3a78ad640d188f4622ad6d1f47e99bc3f7319293
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index d2ea566db285..46bf6f979a3e 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -120,9 +120,7 @@ rec {
 
   # Return a modified stdenv that builds static libraries instead of
   # shared libraries.
-  makeStaticLibraries = stdenv:
-    stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
+  makeStaticLibraries = extendMkDerivationArgs (args: {
         dontDisableStatic = true;
       } // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
         configureFlags = (args.configureFlags or []) ++ [
@@ -132,7 +130,6 @@ rec {
         cmakeFlags = (args.cmakeFlags or []) ++ [ "-DBUILD_SHARED_LIBS:BOOL=OFF" ];
         mesonFlags = (args.mesonFlags or []) ++ [ "-Ddefault_library=static" ];
       });
-    });
 
   # Best effort static binaries. Will still be linked to libSystem,
   # but more portable than Nix store binaries.
@@ -171,12 +168,11 @@ rec {
   /* Modify a stdenv so that all buildInputs are implicitly propagated to
      consuming derivations
   */
-  propagateBuildInputs = stdenv:
-    stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs' old (args: {
+  propagateBuildInputs = extendMkDerivationArgs (args: {
         propagatedBuildInputs = (args.propagatedBuildInputs or []) ++ (args.buildInputs or []);
         buildInputs = [];
-      });
+  });
+
   /* Modify a stdenv so as to extend `mkDerivation`'s arguments.
      A stronger version of `addAttrsToDerivation`.
 
@@ -200,13 +196,11 @@ rec {
            { env.NIX_CFLAGS_COMPILE = "-O0"; }
            stdenv;
   */
-  addAttrsToDerivation = extraAttrs: stdenv: stdenv.override (old: {
-    mkDerivationFromStdenv = extendMkDerivationArgs' old (_: extraAttrs);
-  });
+  addAttrsToDerivation = extraAttrs: extendMkDerivationArgs (_: extraAttrs);
 
 
   /* Use the trace output to report all processed derivations with their
-     license name.
+     licen:se name.
   */
   traceDrvLicenses = stdenv:
     stdenv.override (old: {
