From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/promtail: Replace custom `jq`-based `runCommand` with `pkgs.formats`
Date: Sun, 26 May 2024 20:00:34 +0000
Message-ID: <314933.patch.94b7b469aa6a@nixpkgs.nixlore.dev>
In-Reply-To: <314933@nixpkgs.nixlore.dev>
References: <314933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314933/commits/94b7b469aa6ae3f3b7adb08d325eaa6eb434735e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/promtail.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
index d6038055c05c..7dabe13de41d 100644
--- a/nixos/modules/services/logging/promtail.nix
+++ b/nixos/modules/services/logging/promtail.nix
@@ -2,9 +2,11 @@
 let
   cfg = config.services.promtail;
 
-  prettyJSON = conf: pkgs.runCommandLocal "promtail-config.json" {} ''
-    echo '${builtins.toJSON conf}' | ${pkgs.buildPackages.jq}/bin/jq 'del(._module)' > $out
-  '';
+  format = pkgs.formats.json {};
+  prettyJSON = conf: with lib; pipe conf [
+    (flip removeAttrs [ "_module" ])
+    (format.generate "promtail-config.json")
+  ];
 
   allowSystemdJournal = cfg.configuration ? scrape_configs && lib.any (v: v ? journal) cfg.configuration.scrape_configs;
 
@@ -20,7 +22,7 @@ in {
     enable = mkEnableOption "the Promtail ingresser";
 
     configuration = mkOption {
-      type = (pkgs.formats.json {}).type;
+      type = format.type;
       description = ''
         Specify the configuration for Promtail in Nix.
         This option will be ignored if `services.promtail.configFile` is defined.
