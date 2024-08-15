From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] nixos/ayatana-indicators: Support new passthru.ayatana-indicators format
Date: Thu, 15 Aug 2024 20:39:52 +0000
Message-ID: <334952.patch.4403f7f6c30d@nixpkgs.nixlore.dev>
In-Reply-To: <334952@nixpkgs.nixlore.dev>
References: <334952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334952/commits/4403f7f6c30d37e7d8553908c90fb19ff7aeaed7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/ayatana-indicators.nix  | 35 +++++++++++++++----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/ayatana-indicators.nix b/nixos/modules/services/desktops/ayatana-indicators.nix
index 5a3d4eed8f65..410c17f9b87f 100644
--- a/nixos/modules/services/desktops/ayatana-indicators.nix
+++ b/nixos/modules/services/desktops/ayatana-indicators.nix
@@ -20,11 +20,12 @@ in
       example = lib.literalExpression "with pkgs; [ ayatana-indicator-messages ]";
       description = ''
         List of packages containing Ayatana Indicator services
-        that should be brought up by the SystemD "ayatana-indicators" user target.
+        that should be brought up by a SystemD "ayatana-indicators" user target.
 
         Packages specified here must have passthru.ayatana-indicators set correctly.
 
         If, how, and where these indicators are displayed will depend on your DE.
+        Which target they will be brought up by depends on the packages' passthru.ayatana-indicators.
       '';
     };
   };
@@ -39,16 +40,36 @@ in
     # libayatana-common's ayatana-indicators.target with explicit Wants & Before to bring up requested indicator services
     systemd.user.targets =
       let
-        indicatorServices = lib.lists.flatten (
-          map (pkg: (map (ind: "${ind}.service") pkg.passthru.ayatana-indicators)) cfg.packages
-        );
+        namesToServices = map (indicator: "${indicator}.service");
+        indicatorServices =
+          target:
+          lib.lists.flatten (
+            map (
+              pkg:
+              if lib.isList pkg.passthru.ayatana-indicators then
+                # Old format, add to every target
+                (lib.warn "${pkg.name} is using the old passthru.ayatana-indicators format, please update it!" (
+                  namesToServices pkg.passthru.ayatana-indicators
+                ))
+              else
+                # New format, filter by target being mentioned
+                (namesToServices (
+                  builtins.filter (
+                    service:
+                    builtins.any (
+                      targetPrefix: "${targetPrefix}-indicators" == target
+                    ) pkg.passthru.ayatana-indicators.${service}
+                  ) (builtins.attrNames pkg.passthru.ayatana-indicators)
+                ))
+            ) cfg.packages
+          );
       in
       lib.attrsets.mapAttrs
-        (_: desc: {
+        (name: desc: {
           description = "Target representing the lifecycle of the ${desc}. Each indicator should be bound to it in its individual service file";
           partOf = [ "graphical-session.target" ];
-          wants = indicatorServices;
-          before = indicatorServices;
+          wants = indicatorServices name;
+          before = indicatorServices name;
         })
         {
           ayatana-indicators = "Ayatana Indicators";
