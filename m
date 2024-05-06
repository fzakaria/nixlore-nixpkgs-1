From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/sssd: Add sudoIntegration option
Date: Mon, 06 May 2024 18:14:17 +0000
Message-ID: <309612.patch.75738f4b4388@nixpkgs.nixlore.dev>
In-Reply-To: <309612@nixpkgs.nixlore.dev>
References: <309612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309612/commits/75738f4b438802280e3f02010b3de88614ce8b3d
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sssd.nix | 34 ++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 4429b20174d9..d50472aef2de 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -43,6 +43,15 @@ in {
         '';
       };
 
+      sudoIntegration = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to make sudo look for sudoers rules from SSS.
+          For this to work, the `sudo` service must be enabled in the sssd configuration.
+        '';
+      };
+
       kcm = mkOption {
         type = types.bool;
         default = false;
@@ -51,6 +60,7 @@ in {
           Kerberos will be configured to cache credentials in SSS.
         '';
       };
+
       environmentFile = mkOption {
         type = types.nullOr types.path;
         default = null;
@@ -149,18 +159,24 @@ in {
     })
 
     (mkIf cfg.sshAuthorizedKeysIntegration {
-    # Ugly: sshd refuses to start if a store path is given because /nix/store is group-writable.
-    # So indirect by a symlink.
-    environment.etc."ssh/authorized_keys_command" = {
-      mode = "0755";
-      text = ''
+      # Ugly: sshd refuses to start if a store path is given because /nix/store is group-writable.
+      # So indirect by a symlink.
+      environment.etc."ssh/authorized_keys_command" = {
+        mode = "0755";
+        text = ''
         #!/bin/sh
         exec ${pkgs.sssd}/bin/sss_ssh_authorizedkeys "$@"
       '';
-    };
-    services.openssh.authorizedKeysCommand = "/etc/ssh/authorized_keys_command";
-    services.openssh.authorizedKeysCommandUser = "nobody";
-  })];
+      };
+      services.openssh.authorizedKeysCommand = "/etc/ssh/authorized_keys_command";
+      services.openssh.authorizedKeysCommandUser = "nobody";
+    })
+
+    (mkIf cfg.sudoIntegration {
+      security.sudo.package = pkgs.sudoWithSssd;
+      system.nssDatabases.sudoers = [ "sss" ];
+    })
+  ];
 
   meta.maintainers = with maintainers; [ bbigras ];
 }
