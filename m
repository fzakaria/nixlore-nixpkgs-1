From: "Benedikt von Blomberg" <github@bvb.anonaddy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ddclient: added assertions for passwordFile and secretsFile
Date: Wed, 09 Jul 2025 21:23:34 +0000
Message-ID: <423898.patch.6ad9c8f08e66@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898/commits/6ad9c8f08e66c2575d19c4092aa6fa8c6268ccf7
X-GitHub-Login: 1randomguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix fmt
---
 nixos/modules/services/networking/ddclient.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 17fa7a2f7f6e..fed65ee8ec16 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -262,6 +262,17 @@ in
       lib.optional (cfg.use != "")
         "Setting `use` is deprecated, ddclient now supports `usev4` and `usev6` for separate IPv4/IPv6 configuration.";
 
+    assertions = [
+      {
+        assertion = !((cfg.passwordFile != null) && (cfg.secretsFile != null));
+        message = "You cannot use both services.ddclient.passwordFile and services.ddclient.secretsFile at the same time.";
+      }
+      {
+        assertion = !(cfg.protocol == "nsupdate") || (cfg.passwordFile == null && cfg.secretsFile == null);
+        message = "You cannot use services.ddclient.passwordFile and or services.ddclient.secretsFile when services.ddclient.protocol is \"nsupdate\".";
+      }
+    ];
+
     systemd.services.ddclient = {
       description = "Dynamic DNS Client";
       wantedBy = [ "multi-user.target" ];
