From: "Cabia Rangris" <me+gh@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] assertion for extraSettings
Date: Mon, 03 Feb 2025 01:56:12 +0000
Message-ID: <378998.patch.0ed008675489@nixpkgs.nixlore.dev>
In-Reply-To: <378998@nixpkgs.nixlore.dev>
References: <378998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378998/commits/0ed008675489a71807ac4ea8fcfa277e751c34c1
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index b802f6fa0378..aba814383be0 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -172,6 +172,10 @@ in
         assertion = (cfg.configFile != null) != (cfg.settings != null);
         message = "You need to either specify services.klipper.settings or services.klipper.configFile.";
       }
+      {
+        assertion = (cfg.configFile != null) && (cfg.extraSettings != null);
+        message = "You can't use services.klipper.extraSettings with services.klipper.configFile.";
+      }
     ];
 
     services.klipper = lib.mkIf cfg.octoprintIntegration {
