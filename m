From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fix: module includes openbao in SystemPackages
Date: Mon, 03 Mar 2025 23:54:02 +0000
Message-ID: <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/e803cf377ae7940c6164ba7f7e7b2edbb128158c
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/openbao.nix | 2 ++
 nixos/tests/openbao-dev.nix                 | 1 -
 nixos/tests/openbao-postgresql.nix          | 1 -
 nixos/tests/openbao.nix                     | 1 -
 4 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
index ce012ade6f42..3aa04fe99e49 100644
--- a/nixos/modules/services/security/openbao.nix
+++ b/nixos/modules/services/security/openbao.nix
@@ -194,6 +194,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.openbao ];
+
     assertions = [
       {
         assertion = cfg.storageBackend == "inmem" -> (cfg.storagePath == null && cfg.storageConfig == null);
diff --git a/nixos/tests/openbao-dev.nix b/nixos/tests/openbao-dev.nix
index 74fc266d8b90..20786a9229fb 100644
--- a/nixos/tests/openbao-dev.nix
+++ b/nixos/tests/openbao-dev.nix
@@ -9,7 +9,6 @@
   nodes.machine =
     { pkgs, config, ... }:
     {
-      environment.systemPackages = [ pkgs.openbao ];
       environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
       environment.variables.VAULT_TOKEN = "phony-secret";
 
diff --git a/nixos/tests/openbao-postgresql.nix b/nixos/tests/openbao-postgresql.nix
index d9c63f9c78af..5b099c30b6f1 100644
--- a/nixos/tests/openbao-postgresql.nix
+++ b/nixos/tests/openbao-postgresql.nix
@@ -15,7 +15,6 @@
   nodes.machine =
     { lib, pkgs, ... }:
     {
-      environment.systemPackages = [ pkgs.openbao ];
       environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
       services.openbao.enable = true;
       services.openbao.extraSettingsPaths = [ "/run/openbao.hcl" ];
diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
index 3c5fd141945e..cc71e88e765b 100644
--- a/nixos/tests/openbao.nix
+++ b/nixos/tests/openbao.nix
@@ -7,7 +7,6 @@
   nodes.machine =
     { pkgs, ... }:
     {
-      environment.systemPackages = [ pkgs.openbao ];
       environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
       services.openbao.enable = true;
     };
