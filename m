From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] make-derivation.nix: Make makeDerivationArguments responsible for __darwinAllowLocalNetworking
Date: Mon, 11 Mar 2024 20:11:21 +0000
Message-ID: <295105.patch.52815612a5a7@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/52815612a5a7b31693dccc162a340e4f0b83da24
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 553616e06c5e..4930cb3a1490 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -116,7 +116,7 @@ let
     else drv;
 
   # Subset of argument, matching mkDerivation below
-  makeDerivationArgument = { cmakeFlags, mesonFlags, __darwinAllowLocalNetworking }:
+  makeDerivationArgument = { cmakeFlags, mesonFlags }:
   attrs@{
     separateDebugInfo ? false,
     outputs ? [ "out" ],
@@ -157,6 +157,7 @@ let
 
     __impureHostDeps ? [],
     __propagatedImpureHostDeps ? [],
+    __darwinAllowLocalNetworking ? false,
 
     sandboxProfile ? "",
     propagatedSandboxProfile ? "",
@@ -524,7 +525,6 @@ let
       else if attrs.version or null != null
       then builtins.unsafeGetAttrPos "version" attrs
       else builtins.unsafeGetAttrPos "name" attrs)
-, __darwinAllowLocalNetworking ? false
 
 # Experimental.  For simple packages mostly just works,
 # but for anything complex, be prepared to debug if enabling.
@@ -549,7 +549,7 @@ let
   envIsExportable = isAttrs env && !isDerivation env;
 
   derivationArg = makeDerivationArgument
-    { inherit cmakeFlags mesonFlags __darwinAllowLocalNetworking; }
+    { inherit cmakeFlags mesonFlags; }
     (removeAttrs
       attrs
         (["meta" "passthru" "pos"]
