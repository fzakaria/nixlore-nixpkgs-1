From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/opendkim: set explicit usage with assertions
Date: Wed, 12 Feb 2025 11:18:07 +0000
Message-ID: <381432.patch.b70b49083d1d@nixpkgs.nixlore.dev>
In-Reply-To: <381432@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432/commits/b70b49083d1dfd8b7a6f9739fb530f06e6d9c785
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index 0ea2b622aef7..156ab9763a92 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -165,6 +165,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.domainConfigs != { } && cfg.configFile != null);
+        message = "services.opendkim: Cannot use both 'domainConfigs' and 'configFile' options simultaneously. Please use either one or the other.";
+      }
+    ];
+
     users.users = lib.optionalAttrs (cfg.user == "opendkim") {
       opendkim = {
         group = cfg.group;
