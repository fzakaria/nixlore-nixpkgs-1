From: "Maxine Aubrey" <max@ine.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pam: switch to using lastlog2
Date: Sat, 20 Jan 2024 13:40:39 +0000
Message-ID: <282337.patch.dfd3931018cf@nixpkgs.nixlore.dev>
In-Reply-To: <282337@nixpkgs.nixlore.dev>
References: <282337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282337/commits/dfd3931018cfd25c37d81ac96c8956e4d46dd382
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 111be7057afc..e17f0d5ef75d 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -813,7 +813,7 @@ let
             skel = config.security.pam.makeHomeDir.skelDirectory;
             inherit (config.security.pam.makeHomeDir) umask;
           }; }
-          { name = "lastlog"; enable = cfg.updateWtmp; control = "required"; modulePath = "${pkgs.pam}/lib/security/pam_lastlog.so"; settings = {
+          { name = "lastlog"; enable = cfg.updateWtmp; control = "required"; modulePath = "${pkgs.pam_lastlog2}/lib/security/pam_lastlog2.so"; settings = {
             silent = true;
           }; }
           { name = "ecryptfs"; enable = config.security.pam.enableEcryptfs; control = "optional"; modulePath = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"; }
@@ -1520,6 +1520,10 @@ in
 
     environment.etc = mapAttrs' makePAMService config.security.pam.services;
 
+    systemd.packages = optionals config.security.pam.services.login.updateWtmp [ pkgs.pam_lastlog2 ];
+    systemd.services.lastlog2-import.enable = config.security.pam.services.login.updateWtmp;
+    systemd.tmpfiles.packages = optionals config.security.pam.services.login.updateWtmp [ pkgs.pam_lastlog2 ];
+
     security.pam.services =
       { other.text =
           ''
