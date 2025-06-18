From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat(buildGoModule): add goModules (dependency FOD) to passthru
Date: Wed, 18 Jun 2025 13:48:57 +0000
Message-ID: <417855.patch.f5daf8a5f232@nixpkgs.nixlore.dev>
In-Reply-To: <417855@nixpkgs.nixlore.dev>
References: <417855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417855/commits/f5daf8a5f232097c9e228e742cb3d151fc66afc1
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 9b692b4f6dec..16f689384a43 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -66,14 +66,7 @@ lib.extendMkDerivation {
 
       ...
     }@args:
-    {
-      inherit
-        modRoot
-        vendorHash
-        deleteVendor
-        proxyVendor
-        goSum
-        ;
+    let
       goModules =
         if (finalAttrs.vendorHash == null) then
           ""
@@ -203,6 +196,16 @@ lib.extendMkDerivation {
             # in case an overlay clears passthru by accident, don't fail evaluation
           }).overrideAttrs
             (finalAttrs.passthru.overrideModAttrs or overrideModAttrs);
+    in
+    {
+      inherit
+        modRoot
+        vendorHash
+        deleteVendor
+        proxyVendor
+        goSum
+        goModules
+        ;
 
       nativeBuildInputs = [ go ] ++ nativeBuildInputs;
 
@@ -389,7 +392,7 @@ lib.extendMkDerivation {
       disallowedReferences = lib.optional (!allowGoReference) go;
 
       passthru = {
-        inherit go;
+        inherit go goModules;
         # Canonicallize `overrideModAttrs` as an attribute overlay.
         # `passthru.overrideModAttrs` will be overridden
         # when users want to override `goModules`.
