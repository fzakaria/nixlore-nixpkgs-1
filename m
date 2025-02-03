From: "Cabia Rangris" <me+gh@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] do not generate extra file for config extra
Date: Mon, 03 Feb 2025 01:56:10 +0000
Message-ID: <378998.patch.8831466025fd@nixpkgs.nixlore.dev>
In-Reply-To: <378998@nixpkgs.nixlore.dev>
References: <378998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378998/commits/8831466025fd8438cdccde28e3ec953f0d2d7229
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index c55bd9493c3b..241dec47c0fd 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -187,10 +187,7 @@ in
           + lib.optionalString (cfg.logFile != null) " --logfile=${cfg.logFile}";
         printerConfig =
           if cfg.settings != null then
-            pkgs.concatText "klipper.cfg" [
-              (format.generate "klipper.cfg" cfg.settings)
-              (pkgs.writeText "klipper-extra.cfg" cfg.extraSettings)
-            ]
+              builtins.toFile "klipper.cfg" ((format.generate "" cfg.settings).text + cfg.extraSettings)
           else
             cfg.configFile;
       in
