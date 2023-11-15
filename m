From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/plantuml-server: remove deprecated allowPlantumlInclude option
Date: Wed, 15 Nov 2023 00:06:09 +0000
Message-ID: <267560.patch.8c7c1e7a3026@nixpkgs.nixlore.dev>
In-Reply-To: <267560@nixpkgs.nixlore.dev>
References: <267560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267560/commits/8c7c1e7a302671c685cbcfc3730b6d33dfde34b9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/plantuml/plantuml-server/pull/301
---
 nixos/modules/services/web-apps/plantuml-server.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/plantuml-server.nix b/nixos/modules/services/web-apps/plantuml-server.nix
index 4e24b3f24b10..1fa69814c6c9 100644
--- a/nixos/modules/services/web-apps/plantuml-server.nix
+++ b/nixos/modules/services/web-apps/plantuml-server.nix
@@ -8,6 +8,7 @@ let
     mkIf
     mkOption
     mkPackageOptionMD
+    mkRemovedOptionModule
     types
     ;
 
@@ -16,6 +17,10 @@ let
 in
 
 {
+  imports = [
+    (mkRemovedOptionModule [ "services" "plantuml-server" "allowPlantumlInclude" ] "This option has been removed from PlantUML.")
+  ];
+
   options = {
     services.plantuml-server = {
       enable = mkEnableOption (mdDoc "PlantUML server");
@@ -86,12 +91,6 @@ in
         default = null;
         description = mdDoc "When calling the proxy endpoint, the value of HTTP_AUTHORIZATION will be used to set the HTTP Authorization header.";
       };
-
-      allowPlantumlInclude = mkOption {
-        type = types.bool;
-        default = false;
-        description = mdDoc "Enables !include processing which can read files from the server into diagrams. Files are read relative to the current working directory.";
-      };
     };
   };
 
@@ -106,7 +105,6 @@ in
         GRAPHVIZ_DOT = "${cfg.graphvizPackage}/bin/dot";
         PLANTUML_STATS = if cfg.plantumlStats then "on" else "off";
         HTTP_AUTHORIZATION = cfg.httpAuthorization;
-        ALLOW_PLANTUML_INCLUDE = if cfg.allowPlantumlInclude then "true" else "false";
       };
       script = ''
       ${cfg.packages.jdk}/bin/java \
