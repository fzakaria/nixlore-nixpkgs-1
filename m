From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] cc-wrapper: accommodate Nix's wacky shadowing rules
Date: Sat, 20 Jan 2024 04:51:47 +0000
Message-ID: <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
In-Reply-To: <282221@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221/commits/c940f6ee60f7b87d60b64e046bab87df8552e79f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 34 ++++++++++++-----------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3911481c3350..da82621da610 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -56,6 +56,24 @@
 }:
 
 let libcxx_args = libcxx; in
+let
+  stdenv = stdenvNoCC;
+
+  useGccForLibs = useCcForLibs
+    && libcxx_args == null
+    && !stdenv.targetPlatform.isDarwin
+    && !(stdenv.targetPlatform.useLLVM or false)
+    && !(stdenv.targetPlatform.useAndroidPrebuilt or false)
+    && !(stdenv.targetPlatform.isiOS or false)
+    && gccForLibs != null;
+
+  libcxx =
+    if libcxx_args != null
+    then libcxx_args
+    else if useGccForLibs
+    then lib.getLib gccForLibs
+    else null;
+in
 
 with lib;
 
@@ -66,7 +84,6 @@ assert !(nativeLibc && noLibc);
 assert (noLibc || nativeLibc) == (libc == null);
 
 let
-  stdenv = stdenvNoCC;
   inherit (stdenv) hostPlatform targetPlatform;
 
   includeFortifyHeaders' = if includeFortifyHeaders != null
@@ -102,21 +119,6 @@ let
   expand-response-params =
     lib.optionalString ((buildPackages.stdenv.hasCC or false) && buildPackages.stdenv.cc != "/dev/null") (import ../expand-response-params { inherit (buildPackages) stdenv; });
 
-  useGccForLibs = useCcForLibs
-    && libcxx_args == null
-    && !stdenv.targetPlatform.isDarwin
-    && !(stdenv.targetPlatform.useLLVM or false)
-    && !(stdenv.targetPlatform.useAndroidPrebuilt or false)
-    && !(stdenv.targetPlatform.isiOS or false)
-    && gccForLibs != null;
-
-  libcxx =
-    if libcxx_args != null
-    then libcxx_args
-    else if useGccForLibs
-    then getLib gccForLibs
-    else null;
-
   # Analogously to cc_solib
   libcxx_solib = "${lib.getLib libcxx}/lib";
 
