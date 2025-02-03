From: "Cabia Rangris" <me+gh@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] !fixup do not
Date: Mon, 03 Feb 2025 01:56:11 +0000
Message-ID: <378998.patch.6ffc0569a6ae@nixpkgs.nixlore.dev>
In-Reply-To: <378998@nixpkgs.nixlore.dev>
References: <378998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378998/commits/6ffc0569a6ae36ba39d7ca0e852c659e4a4bea7a
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 241dec47c0fd..b802f6fa0378 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -187,7 +187,7 @@ in
           + lib.optionalString (cfg.logFile != null) " --logfile=${cfg.logFile}";
         printerConfig =
           if cfg.settings != null then
-              builtins.toFile "klipper.cfg" ((format.generate "" cfg.settings).text + cfg.extraSettings)
+            builtins.toFile "klipper.cfg" ((format.generate "" cfg.settings).text + cfg.extraSettings)
           else
             cfg.configFile;
       in
