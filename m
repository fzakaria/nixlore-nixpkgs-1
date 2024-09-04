From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] macos-builder: use virtualisation.diskSize...
Date: Wed, 04 Sep 2024 12:54:33 +0000
Message-ID: <339535.patch.94634e82f805@nixpkgs.nixlore.dev>
In-Reply-To: <339535@nixpkgs.nixlore.dev>
References: <339535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339535/commits/94634e82f80535c068ffabb6b2388333a9a17978
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and drop virtualisation.darwin-builder.diskSize.

This makes negative diskSizes illegal.
---
 nixos/modules/profiles/macos-builder.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index a0a9de0848e3..28832d2b7157 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -20,6 +20,19 @@ in
   imports = [
     ../virtualisation/qemu-vm.nix
 
+    (lib.mkRenamedOptionModuleWith {
+      sinceRelease = 2411;
+      from = [
+        "virtualisation"
+        "darwin-builder"
+        "diskSize"
+      ];
+      to = [
+        "virtualisation"
+        "diskSize"
+      ];
+    })
+
     # Avoid a dependency on stateVersion
     {
       disabledModules = [
@@ -35,13 +48,9 @@ in
     }
   ];
 
+  options.virtualisation.description = "The maximum disk space allocated to the runner in megabytes";
+
   options.virtualisation.darwin-builder = with lib; {
-    diskSize = mkOption {
-      default = 20 * 1024;
-      type = types.int;
-      example = 30720;
-      description = "The maximum disk space allocated to the runner in MB";
-    };
     memorySize = mkOption {
       default = 3 * 1024;
       type = types.int;
@@ -239,7 +248,7 @@ in
     '';
 
     virtualisation = {
-      diskSize = cfg.diskSize;
+      diskSize = lib.mkDefault (20 * 1024);
 
       memorySize = cfg.memorySize;
 
