From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: nix.sshServe: add trusted option
Date: Wed, 23 Apr 2025 14:24:01 +0000
Message-ID: <401132.patch.7b593827dda6@nixpkgs.nixlore.dev>
In-Reply-To: <401132@nixpkgs.nixlore.dev>
References: <401132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401132/commits/7b593827dda6d3f65bdd344f1da1b80a790e1a14
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-ssh-serve.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
index b27ef03dae6f..3b09ca0f1be0 100644
--- a/nixos/modules/services/misc/nix-ssh-serve.nix
+++ b/nixos/modules/services/misc/nix-ssh-serve.nix
@@ -26,7 +26,13 @@ in
       write = lib.mkOption {
         type = lib.types.bool;
         default = false;
-        description = "Whether to enable writing to the Nix store as a remote store via SSH. Note: the sshServe user is named nix-ssh and is not a trusted-user. nix-ssh should be added to the {option}`nix.settings.trusted-users` option in most use cases, such as allowing remote building of derivations.";
+        description = "Whether to enable writing to the Nix store as a remote store via SSH. Note: by default, the sshServe user is named nix-ssh and is not a trusted-user. nix-ssh should be added to the {option}`nix.sshServe.trusted` option in most use cases, such as allowing remote building of derivations to anonymous people based on ssh key";
+      };
+
+      trusted = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to add nix-ssh to the nix.settings.trusted-users";
       };
 
       keys = lib.mkOption {
@@ -59,6 +65,8 @@ in
     };
     users.groups.nix-ssh = { };
 
+    nix.settings.trusted-users = lib.mkIf cfg.trusted [ "nix-ssh" ];
+
     services.openssh.enable = true;
 
     services.openssh.extraConfig = ''
