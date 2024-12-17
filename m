From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vmware.guest: Add vmtoolsd options
Date: Tue, 17 Dec 2024 09:44:50 +0000
Message-ID: <365854.patch.821ccf64d568@nixpkgs.nixlore.dev>
In-Reply-To: <365854@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854/commits/821ccf64d568ef8ea2bcc5d812708806736d7f0c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vmware-guest.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 5b9f309f153a..eb118a55479b 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -59,6 +59,66 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
+    security.pam.services.vmtoolsd = {
+      rules = {
+        account = {
+          unix = {
+            control = "required";
+            modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
+          };
+        };
+
+        auth = {
+          unix = {
+            control = "sufficient";
+            modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
+            settings = {
+              likeauth = true;
+              try_first_pass = true;
+            };
+          };
+          deny = {
+            control = "required";
+            modulePath = "${config.security.pam.package}/lib/security/pam_deny.so";
+          };
+        };
+
+        password = {
+          unix = {
+            control = "sufficient";
+            modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
+            settings = {
+              nullok = true;
+              yescrypt = true;
+            };
+          };
+        };
+
+        session = {
+          env = {
+            control = "required";
+            modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
+            settings = {
+              conffile = "/etc/pam/environment";
+              readenv = 0;
+            };
+          };
+          unix = {
+            control = "required";
+            modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
+          };
+          loginuid = {
+            control = "required";
+            modulePath = "${config.security.pam.package}/lib/security/pam_loginuid.so";
+          };
+          systemd = {
+            control = "optional";
+            modulePath = "${config.systemd.package}/lib/security/pam_systemd.so";
+          };
+        };
+      };
+    };
+
     systemd.services.vmware = {
       description = "VMWare Guest Service";
       wantedBy = [ "multi-user.target" ];
