From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flake: Add lib.lib
Date: Sun, 13 Apr 2025 11:24:00 +0000
Message-ID: <398332.patch.04ed4be91406@nixpkgs.nixlore.dev>
In-Reply-To: <398332@nixpkgs.nixlore.dev>
References: <398332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398332/commits/04ed4be914063e326b269327d8bf04e0db710b11
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple preparation for plans discussed in
- https://github.com/NixOS/nixpkgs/pull/376033

Crucially, without these changes, the identifier `lib` has too many
meanings and therefore doesn't mean anything, making it unmaintainable.
---
 flake.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/flake.nix b/flake.nix
index 3bd0a48a5cce..d7e921f88de0 100644
--- a/flake.nix
+++ b/flake.nix
@@ -18,8 +18,7 @@
           inherit system;
         }
       );
-    in
-    {
+
       /**
         `nixpkgs.lib` is a combination of the [Nixpkgs library](https://nixos.org/manual/nixpkgs/unstable/#id-1.4), and other attributes
         that are _not_ part of the Nixpkgs library, but part of the Nixpkgs flake:
@@ -30,7 +29,7 @@
       */
       # DON'T USE lib.extend TO ADD NEW FUNCTIONALITY.
       # THIS WAS A MISTAKE. See the warning in lib/default.nix.
-      lib = lib.extend (
+      legacyFlakeLib = lib.extend (
         final: prev: {
 
           /**
@@ -96,6 +95,26 @@
         }
       );
 
+      # The `lib` flake output attribute which isn't an unsound merger of the flake `lib` and the Nixpkgs standard library.
+      newFlakeLib = {
+        inherit lib;
+      };
+
+    in
+    {
+
+      /**
+        `lib` is the standard flake attribute for libraries. The nixpkgs flake
+        includes libraries for
+        - The Nixpkgs standard library, also known as `lib` or (here) `nixpkgsFlake.lib.lib`
+        - NixOS: `nixpkgsFlake.lib.nixos` and `nixpkgsFlake.lib.nixosSystem`
+
+        Before Nixpkgs 25.05, `lib` was a combination of the Nixpkgs standard library *and* the NixOS library.
+        In Nixpkgs 25.05, this continues to be the case, while making available `nixpkgsFlake.lib.lib` to clear the way
+        for an ecosystem-wide migration.
+      */
+      lib = legacyFlakeLib // newFlakeLib;
+
       checks = forAllSystems (
         system:
         { }
