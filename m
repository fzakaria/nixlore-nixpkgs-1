From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] Added variable that can be passed in as environment variable or with the --args parameter.
Date: Mon, 05 Aug 2024 04:06:14 +0000
Message-ID: <332392.patch.2ad107083a82@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/2ad107083a826665f06225fefad644f342686d47
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Makefile         |  2 +-
 README.md        | 13 +++++++++++++
 packages/iso.nix | 12 ++++++++++--
 3 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/Makefile b/Makefile
index 2dc66c193469..fe568e014eb4 100644
--- a/Makefile
+++ b/Makefile
@@ -4,7 +4,7 @@ clean:
 	rm -rf result
 
 iso:
-	nix build '.#iso'
+	nix --extra-experimental-features nix-command --extra-experimental-features flakes build '.#iso'
 
 install:
 	sudo cp result/iso/nixos.iso ~/Downloads/nixos.iso
diff --git a/README.md b/README.md
index d51d8431f56f..747277614d91 100644
--- a/README.md
+++ b/README.md
@@ -4,3 +4,16 @@ XnodeOS is a modularised configurable operating-system for servers built on NixO
 ## building
 1. `make clean`
 2. `make iso`
+
+## requirements
+You must have the nix package installed for this build to work.
+
+
+### FEATURE: SSH-Keys
+In the local environment where you are running make iso you need to pass the key in by one of the following methods:
+Export an environment Variable
+`export sshPublicKey="ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC ..."`
+CLI Parameter (in Makefile under make iso)
+`nix-build --arg sshPublicKey "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC ..."`
+
+Note/to-do: Testing inadequate so far due to a VM networking issue.
diff --git a/packages/iso.nix b/packages/iso.nix
index 0eeea991a01f..7e3b56cd9943 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -1,4 +1,4 @@
-{ inputs, ... }@flakeContext:
+{ inputs, sshPubKey ? "", ... }@flakeContext:
 let
   isoModule = { config, lib, pkgs, ... }: {
     config = {
@@ -39,12 +39,20 @@ let
       };
       users = {
         users = {
-          xnode = {
+          "xnode" = {
             isNormalUser = true;
             password = "xnode";
+            openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
           };
         };
       };
+      services = {
+        openssh = {
+          enable = true;
+          settings.PasswordAuthentication = false;
+          settings.KbdInteractiveAuthentication = false;
+        };
+      };
     };
   };
 in
