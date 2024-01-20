From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] Specify guest *system* instead of guest *packages*
Date: Sat, 20 Jan 2024 19:31:16 +0000
Message-ID: <282401.patch.90679ea06c7f@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/90679ea06c7f5ad3538d8c3940aba576865609bf
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… based on feedback from @roberth

This plays nicer with other changes the user might want to make and
also works in conjunction with the `pkgsReadOnly`.

Note that this required deleting the `nixpkgs.pkgs` default because
that's not compatible with setting `nixpkgs.system`.  If `nixpkgs.pkgs`
is defined (even as a default-valued option) then `nixpkgs.system` is
ignored.
---
 nixos/lib/testing/nodes.nix            | 11 +++++------
 pkgs/build-support/testers/default.nix |  5 -----
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 5df9aafc37fa..eb9bf27cd8ba 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -16,14 +16,14 @@ let
 
   inherit (hostPkgs) hostPlatform pkgsNative;
 
-  guestPkgs =
+  guestSystem =
     if hostPlatform.isLinux
-    then hostPkgs
+    then hostPkgs.system
     else
       let
         hostToGuest = {
-          "x86_64-darwin" = pkgsNative.gnu64;
-          "aarch64-darwin" = pkgsNative.aarch64-multiplatform;
+          "x86_64-darwin" = "x86_64-linux";
+          "aarch64-darwin" = "aarch64-linux";
         };
 
         supportedHosts = lib.concatStringsSep ", " (lib.attrNames hostToGuest);
@@ -47,14 +47,13 @@ let
             {
               virtualisation.qemu.package = testModuleArgs.config.qemu.package;
               virtualisation.host.pkgs = hostPkgs;
-              nixpkgs.pkgs = guestPkgs;
             })
           ({ options, ... }: {
             key = "nodes.nix-pkgs";
             config = optionalAttrs (!config.node.pkgsReadOnly) (
               mkIf (!options.nixpkgs.pkgs.isDefined) {
                 # TODO: switch to nixpkgs.hostPlatform and make sure containers-imperative test still evaluates.
-                nixpkgs.system = hostPlatform.system;
+                nixpkgs.system = guestSystem;
               }
             );
           })
diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index fc10597e3e12..73cd1899a743 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -121,11 +121,6 @@
         (import ../../../nixos/lib/testing-python.nix {
           inherit (stdenv.hostPlatform) system;
           inherit pkgs;
-          extraConfigurations = [(
-            { lib, ... }: {
-              config.nixpkgs.pkgs = lib.mkDefault pkgs;
-            }
-          )];
         });
     in
       test:
