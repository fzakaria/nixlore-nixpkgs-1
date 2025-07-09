From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mastodon: add option experimentalFeatures
Date: Wed, 09 Jul 2025 21:07:45 +0000
Message-ID: <423892.patch.dbba792d098a@nixpkgs.nixlore.dev>
In-Reply-To: <423892@nixpkgs.nixlore.dev>
References: <423892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423892/commits/dbba792d098ac43da036f1af8f5f18b9488e10ae
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 97831f494d13..577a2220b123 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -58,6 +58,9 @@ let
     }
     // lib.optionalAttrs (cfg.elasticsearch.host != null) { ES_PRESET = cfg.elasticsearch.preset; }
     // lib.optionalAttrs (cfg.elasticsearch.user != null) { ES_USER = cfg.elasticsearch.user; }
+    // lib.optionalAttrs (cfg.experimentalFeatures != [ ]) {
+      EXPERIMENTAL_FEATURES = lib.concatStringsSep "," cfg.experimentalFeatures;
+    }
     // cfg.extraConfig;
 
   systemCallsList = [
@@ -766,6 +769,19 @@ in
           '';
         };
       };
+
+      experimentalFeatures = lib.mkOption {
+        description = ''
+          Allows selectively enabling experimental features behind a flag.
+        '';
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [
+          "fasp"
+          "http_message_signatures"
+          "modern_emojis"
+        ];
+      };
     };
   };
 
