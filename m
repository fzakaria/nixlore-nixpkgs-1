From: "Cabia Rangris" <me+gh@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] !fixup assertions
Date: Mon, 03 Feb 2025 01:56:14 +0000
Message-ID: <378998.patch.28f15ff6fb7a@nixpkgs.nixlore.dev>
In-Reply-To: <378998@nixpkgs.nixlore.dev>
References: <378998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378998/commits/28f15ff6fb7ad031f24f99e410e3eee1572f2055
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index b7bb8531f9bf..0818ba798ba3 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -173,7 +173,7 @@ in
         message = "You need to either specify services.klipper.settings or services.klipper.configFile.";
       }
       {
-        assertion = (cfg.configFile != null) && (cfg.extraSettings != "");
+        assertion = (cfg.configFile != null) -> (cfg.extraSettings != "");
         message = "You can't use services.klipper.extraSettings with services.klipper.configFile.";
       }
     ];
