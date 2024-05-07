From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] disable stackprotector on uclibc
Date: Tue, 07 May 2024 17:20:14 +0000
Message-ID: <309896.patch.dc6ff0bd99d0@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/dc6ff0bd99d097970f706614c07df457ff17c26d
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 02b2bf430231..22f4f2117689 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -43,7 +43,6 @@
     "fortify3"
     "pic"
     "relro"
-    "stackprotector"
     "strictoverflow"
   ] ++ lib.optional (with stdenvNoCC;
     # Musl-based platforms will keep "pie", other platforms will not.
@@ -57,6 +56,7 @@
     #    - static armv7l, where compilation fails.
     && !(targetPlatform.isAarch && targetPlatform.isStatic)
   ) "pie"
+  ++ lib.optional (targetPlatform.libc != "uclibc") "stackprotector"
 
 # Darwin code signing support utilities
 , postLinkSignHook ? null, signingUtils ? null
@@ -160,7 +160,7 @@ stdenvNoCC.mkDerivation {
         '(${concatStringsSep " " (map (pkg: "\"${pkg}\"") pkgs)}))
     '';
 
-    inherit defaultHardeningFlags;
+    defaultHardeningFlags = lib.sort (a: b: a < b) defaultHardeningFlags;
   };
 
   dontBuild = true;
@@ -425,7 +425,7 @@ stdenvNoCC.mkDerivation {
     wrapperName = "BINTOOLS_WRAPPER";
     inherit dynamicLinker targetPrefix suffixSalt coreutils_bin;
     inherit bintools_bin libc_bin libc_dev libc_lib;
-    default_hardening_flags_str = builtins.toString defaultHardeningFlags;
+    default_hardening_flags_str = builtins.toString (lib.sort (a: b: a < b) defaultHardeningFlags);
   };
 
   meta =
