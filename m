From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/docling-serve: update environment variables
Date: Thu, 03 Apr 2025 11:31:14 +0000
Message-ID: <395732.patch.d62fd5fa6c82@nixpkgs.nixlore.dev>
In-Reply-To: <395732@nixpkgs.nixlore.dev>
References: <395732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395732/commits/d62fd5fa6c82f3d153448b417f17aec1ae936130
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/docling-serve.nix | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/docling-serve.nix b/nixos/modules/services/misc/docling-serve.nix
index e717c1fe5e80..b9b7274047e0 100644
--- a/nixos/modules/services/misc/docling-serve.nix
+++ b/nixos/modules/services/misc/docling-serve.nix
@@ -15,6 +15,13 @@ in
       enable = lib.mkEnableOption "Docling Serve server";
       package = lib.mkPackageOption pkgs "docling-serve" { };
 
+      stateDir = lib.mkOption {
+        type = types.path;
+        default = "/var/lib/docling-serve";
+        example = "/home/foo";
+        description = "State directory of Docling Serve.";
+      };
+
       host = lib.mkOption {
         type = types.str;
         default = "127.0.0.1";
@@ -36,11 +43,11 @@ in
       environment = lib.mkOption {
         type = types.attrsOf types.str;
         default = {
-          DOCLING_SERVE_ENABLE_UI = "True";
+          DOCLING_SERVE_ENABLE_UI = "False";
         };
         example = ''
           {
-            DOCLING_SERVE_ENABLE_UI = "False";
+            DOCLING_SERVE_ENABLE_UI = "True";
           }
         '';
         description = ''
@@ -77,11 +84,19 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      environment = cfg.environment;
+      environment = {
+        HF_HOME = ".";
+        EASYOCR_MODULE_PATH = ".";
+        MPLCONFIGDIR = ".";
+      } // cfg.environment;
 
       serviceConfig = {
         ExecStart = "${lib.getExe cfg.package} run --host \"${cfg.host}\" --port ${toString cfg.port}";
         EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        WorkingDirectory = cfg.stateDir;
+        StateDirectory = "docling-serve";
+        RuntimeDirectory = "docling-serve";
+        RuntimeDirectoryMode = "0755";
         PrivateTmp = true;
         DynamicUser = true;
         DevicePolicy = "closed";
