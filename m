From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.linux-builder: set NIX_PATH nixpkgs to pkgs.path
Date: Sun, 19 Nov 2023 15:37:44 +0000
Message-ID: <268523.patch.0f0946889c16@nixpkgs.nixlore.dev>
In-Reply-To: <268523@nixpkgs.nixlore.dev>
References: <268523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268523/commits/0f0946889c16a2f226c6b914f018d94ab020dd26
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/macos-builder.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index d48afed18f7e..782b0b1889d8 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -1,4 +1,4 @@
-{ config, lib, options, ... }:
+{ config, lib, options, pkgs, ... }:
 
 let
   keysDirectory = "/var/keys";
@@ -14,7 +14,10 @@ in
 {
   imports = [
     ../virtualisation/qemu-vm.nix
-
+    # Setting NIX_PATH allows nix-shell and others to work by default
+    {
+      nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
+    }
     # Avoid a dependency on stateVersion
     {
       disabledModules = [
