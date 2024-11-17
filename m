From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] containerd: add updateScript
Date: Sun, 17 Nov 2024 01:59:18 +0000
Message-ID: <356618.patch.429c01fff2ab@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/429c01fff2abe089924fa8ea24ef166e8d0ef873
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 61e7ecd407e8..e508cdedaecc 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   go-md2man,
   kubernetes,
+  nix-update-script,
   nixosTests,
   util-linux,
 }:
@@ -61,9 +62,13 @@ buildGoModule rec {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) docker;
-  } // kubernetes.tests;
+  passthru = {
+    tests = {
+      inherit (nixosTests) docker;
+    } // kubernetes.tests;
+
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Daemon to control runC";
