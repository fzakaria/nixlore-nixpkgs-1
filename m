From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] containerd: add cross compilation tests
Date: Sun, 17 Nov 2024 01:59:25 +0000
Message-ID: <356618.patch.711aab6d45fc@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/711aab6d45fc590c91d7b70eaf2e5f9bb31a4597
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 801243e5bfce..d11a60b9e064 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkgsCross,
   btrfs-progs,
   buildGoModule,
   fetchFromGitHub,
@@ -69,9 +70,18 @@ buildGoModule rec {
   '';
 
   passthru = {
-    tests = {
-      inherit (nixosTests) docker;
-    } // kubernetes.tests;
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux (
+      {
+        cross =
+          let
+            systemString = if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform";
+          in
+          pkgsCross.${systemString}.containerd;
+
+        inherit (nixosTests) docker;
+      }
+      // kubernetes.tests
+    );
 
     updateScript = nix-update-script { };
   };
