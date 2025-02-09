From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart-mail: support adding secrets
Date: Sun, 09 Feb 2025 10:19:28 +0000
Message-ID: <380588.patch.f6f3d482cba2@nixpkgs.nixlore.dev>
In-Reply-To: <380588@nixpkgs.nixlore.dev>
References: <380588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380588/commits/f6f3d482cba23081d202fe1081f7c3c08b082579
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index 6f0820b87f1c..42198573ec09 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -53,6 +53,21 @@ in
         Data directory for stalwart
       '';
     };
+
+    credentials = lib.mkOption {
+      description = ''
+        Credentials envs used to configure Stalwart-Mail secrets.
+        These secrets can be accessed in configuration values with
+        the macros such as
+        `%{file:/run/credentials/stalwart-mail.service/VAR_NAME}%`.
+      '';
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        user_admin_password = "/run/keys/stalwart_admin_password";
+      };
+    };
+
   };
 
   config = lib.mkIf cfg.enable {
@@ -149,6 +164,7 @@ in
             ""
             "${cfg.package}/bin/stalwart-mail --config=${configFile}"
           ];
+          LoadCredential = lib.mapAttrsToList (key: value: "${key}:${value}") cfg.credentials;
 
           StandardOutput = "journal";
           StandardError = "journal";
