From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/67] Avoid top-level `with ...;` in pkgs/development/tools/swiftpm2nix/support.nix
Date: Tue, 19 Mar 2024 23:08:16 +0000
Message-ID: <297289.patch.b13b7cc0400a@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/b13b7cc0400a75f0c162d50961c1e7daacb5761a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/swiftpm2nix/support.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/swiftpm2nix/support.nix b/pkgs/development/tools/swiftpm2nix/support.nix
index dfc2d01a4501..2fa8a36de686 100644
--- a/pkgs/development/tools/swiftpm2nix/support.nix
+++ b/pkgs/development/tools/swiftpm2nix/support.nix
@@ -1,6 +1,14 @@
 { lib, fetchgit, formats }:
-with lib;
+
 let
+  inherit (lib)
+    concatStrings
+    importJSON
+    listToAttrs
+    mapAttrsToList
+    nameValuePair
+    ;
+
   json = formats.json { };
 in rec {
 
@@ -19,7 +27,7 @@ in rec {
   # Make packaging helpers from swiftpm2nix generated output.
   helpers = generated: let
     inherit (import generated) workspaceStateFile hashes;
-    workspaceState = lib.importJSON workspaceStateFile;
+    workspaceState = importJSON workspaceStateFile;
     pinFile = mkPinFile workspaceState;
   in rec {
 
