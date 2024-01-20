From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: create gdm-fingerprint pam config
Date: Sat, 20 Jan 2024 12:26:39 +0000
Message-ID: <282322.patch.411b484df3ec@nixpkgs.nixlore.dev>
In-Reply-To: <282322@nixpkgs.nixlore.dev>
References: <282322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282322/commits/411b484df3ec2590b55acc8950a10c153e51ce2a
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/display-managers/gdm.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 400e5601dc59..08afbf9e457d 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -323,8 +323,21 @@ in
         session   include       login
       '';
 
-    };
+      gdm-fingerprint.text = mkIf config.services.fprintd.enable ''
+        auth       requisite                   pam_nologin.so
+        auth       requisite                   pam_faillock.so preauth
+        auth       required                    ${config.services.fprintd.package}/lib/security/pam_fprintd.so
+        auth       optional                    pam_permit.so
+        auth       optional                    ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
+        auth       optional                    ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so
+
+        account    include                     login
+
+        password   required                    pam_deny.so
 
+        session    include                     login
+      '';
+    };
   };
 
 }
