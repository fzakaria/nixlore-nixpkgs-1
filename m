From: "Thomas Sanchez" <me@thomas-sanchez.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/stirling-pdf: allow custom user/group
Date: Sun, 09 Feb 2025 15:37:01 +0000
Message-ID: <380655.patch.e2d71006be5b@nixpkgs.nixlore.dev>
In-Reply-To: <380655@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655/commits/e2d71006be5bda05a8bd5759269a3faddeeb4a24
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/stirling-pdf.nix        | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index e8352d177944..abcab5c97ed5 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -14,6 +14,18 @@ in
 
     package = lib.mkPackageOption pkgs "stirling-pdf" { };
 
+    user = lib.mkOption {
+      default = "stirling-pdf";
+      description = "User stirling-pdf runs as.";
+      type = lib.types.str;
+    };
+
+    group = lib.mkOption {
+      default = "stirling-pdf";
+      description = "Group stirling-pdf runs as.";
+      type = lib.types.str;
+    };
+
     environment = lib.mkOption {
       type = lib.types.attrsOf (
         lib.types.oneOf [
@@ -49,19 +61,22 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-
     users = {
-      users.stirling-pdf = {
-        isSystemUser = true;
-        home = cfg.dataDir;
-        description = "User for running the stirling-pdf service";
-        group = "stirling-pdf";
+      users = lib.mkIf (cfg.user == "stirling-pdf") {
+        stirling-pdf = {
+          isSystemUser = true;
+          home = cfg.dataDir;
+          description = "User for running the stirling-pdf service";
+          group = cfg.group;
+        };
+      };
+      groups = lib.mkIf (cfg.group == "stirling-pdf") {
+        stirling-pdf = { };
       };
-      groups.stirling-pdf = { };
     };
 
     systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - stirling-pdf stirling-pdf - -"
+      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
     ];
 
     systemd.services.stirling-pdf = {
@@ -108,7 +123,7 @@ in
         RuntimeDirectory = "stirling-pdf";
         StateDirectory = "stirling-pdf";
         SuccessExitStatus = 143;
-        User = "stirling-pdf";
+        User = cfg.user;
         WorkingDirectory = cfg.dataDir;
 
         # Hardening
