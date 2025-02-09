From: "Thomas Sanchez" <me@thomas-sanchez.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/stirling-pdf: allow one to configure a data dir and use a real user
Date: Sun, 09 Feb 2025 15:36:58 +0000
Message-ID: <380655.patch.b2b641d7514f@nixpkgs.nixlore.dev>
In-Reply-To: <380655@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655/commits/b2b641d7514f00d386f417a71a4f8cd26cd496b6
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/stirling-pdf.nix        | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index d3b847be5a76..d3559387f776 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -40,9 +40,30 @@ in
         Secrets should be added in environmentFiles instead of environment.
       '';
     };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/stirling-pdf";
+      description = "Where stirling-pdf stores persistent files";
+    };
   };
 
   config = lib.mkIf cfg.enable {
+
+    users = {
+      users.stirling-pdf = {
+        isSystemUser = true;
+        home = cfg.dataDir;
+        description = "User for running the stirling-pdf service";
+        group = "stirling-pdf";
+      };
+      groups.stirling-pdf = { };
+    };
+
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' - stirling-pdf stirling-pdf - -"
+    ];
+
     systemd.services.stirling-pdf = {
       environment = lib.mapAttrs (_: toString) cfg.environment;
 
@@ -76,18 +97,17 @@ in
       serviceConfig = {
         BindReadOnlyPaths = [ "${pkgs.tesseract}/share/tessdata:/usr/share/tessdata" ];
         CacheDirectory = "stirling-pdf";
-        Environment = [ "HOME=%S/stirling-pdf" ];
+        Environment = [ "HOME=${cfg.dataDir}" ];
         EnvironmentFile = cfg.environmentFiles;
         ExecStart = lib.getExe cfg.package;
         RuntimeDirectory = "stirling-pdf";
         StateDirectory = "stirling-pdf";
         SuccessExitStatus = 143;
         User = "stirling-pdf";
-        WorkingDirectory = "/var/lib/stirling-pdf";
+        WorkingDirectory = cfg.dataDir;
 
         # Hardening
         CapabilityBoundingSet = "";
-        DynamicUser = true;
         LockPersonality = true;
         NoNewPrivileges = true;
         PrivateDevices = true;
