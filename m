From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] Converted all to nixfmt.
Date: Fri, 26 Apr 2024 21:49:00 +0000
Message-ID: <307074.patch.f81003a6cb82@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/f81003a6cb825f6907dff12837dd0b709c089b90
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index 28a9daf3a534..9dea2eaf30e8 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -2,13 +2,18 @@
 
 let
   cfg = config.services.temp-throttle;
-  configFile = let toString = builtins.toString; in
-    "MAX_TEMP=${toString cfg.max_temp}\n" +
-    lib.optionalString (cfg.interval  != null) "INTERVAL=${toString cfg.interval}\n" +
-    lib.optionalString (cfg.temp_file != null) "TEMP_FILE=${cfg.temp_file}\n" +
-    lib.optionalString (cfg.core      != null) "CORE=${toString cfg.core}\n" +
-    lib.optionalString (cfg.log_file  != null) "LOG_FILE=${cfg.log_file}\n"
-  ;
+  configFile = let toString = builtins.toString;
+  in ''
+    MAX_TEMP=${toString cfg.max_temp}
+  '' + lib.optionalString (cfg.interval != null) ''
+    INTERVAL=${toString cfg.interval}
+  '' + lib.optionalString (cfg.temp_file != null) ''
+    TEMP_FILE=${cfg.temp_file}
+  '' + lib.optionalString (cfg.core != null) ''
+    CORE=${toString cfg.core}
+  '' + lib.optionalString (cfg.log_file != null) ''
+    LOG_FILE=${cfg.log_file}
+  '';
 in {
   options = let
     mkOption = lib.mkOption;
