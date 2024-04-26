From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] Removed unneccesary assignment for toString
Date: Fri, 26 Apr 2024 21:49:04 +0000
Message-ID: <307074.patch.242289427ed7@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/242289427ed7806bed50cffeec080ccd02ab2b4e
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index 2f25b64a96b7..d143255d2d17 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -2,8 +2,7 @@
 
 let
   cfg = config.services.temp-throttle;
-  configFile = let toString = builtins.toString;
-  in builtins.toFile "temp-throttle.conf" (''
+  configFile = builtins.toFile "temp-throttle.conf" (''
     MAX_TEMP=${toString cfg.max_temp}
     INTERVAL=${toString cfg.interval}
   '' + lib.optionalString (cfg.temp_file != null) ''
