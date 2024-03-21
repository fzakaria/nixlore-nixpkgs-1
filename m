From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] add assertions
Date: Thu, 21 Mar 2024 04:53:09 +0000
Message-ID: <297619.patch.7ca133da8b98@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/7ca133da8b983df339df4cca7f2569a77217eda5
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/linkwarden.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index 7626899e73b2..7a7300b2c4b7 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -115,6 +115,16 @@ in
 
   };
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.secret != null || cfg.secretFile != null;
+        message = "One of secret or secretFile must be defined";
+      }
+      {
+        assertion = !(cfg.secret == null && cfg.secretFile == null);
+        message = "Only one of secret or secretFile should be defined";
+      }
+    ];
     systemd.services.linkwarden = {
       wantedBy = [ "multi-user.target" ];
       wants = optionals cfg.database.createLocally [ "postgresql.service" ];
