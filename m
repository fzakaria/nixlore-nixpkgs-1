From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/eintopf: rename package to lauti
Date: Thu, 01 May 2025 09:49:43 +0000
Message-ID: <403263.patch.a22c5fac3f57@nixpkgs.nixlore.dev>
In-Reply-To: <403263@nixpkgs.nixlore.dev>
References: <403263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403263/commits/a22c5fac3f57652e35acddab8d563c9b476ee7ec
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/eintopf.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/eintopf.nix b/nixos/modules/services/web-apps/eintopf.nix
index c814e58f6aca..d9bf612042a0 100644
--- a/nixos/modules/services/web-apps/eintopf.nix
+++ b/nixos/modules/services/web-apps/eintopf.nix
@@ -15,14 +15,14 @@ in
 {
   options.services.eintopf = {
 
-    enable = mkEnableOption "Eintopf community event calendar web app";
+    enable = mkEnableOption "Lauti (Eintopf) community event calendar web app";
 
     settings = mkOption {
       type = types.attrsOf types.str;
       default = { };
       description = ''
         Settings to configure web service. See
-        <https://codeberg.org/Klasse-Methode/eintopf/src/branch/main/DEPLOYMENT.md>
+        <https://codeberg.org/Klasse-Methode/lauti/src/branch/main/DEPLOYMENT.md>
         for available options.
       '';
       example = literalExpression ''
@@ -54,7 +54,7 @@ in
       wants = [ "network-online.target" ];
       environment = cfg.settings;
       serviceConfig = {
-        ExecStart = "${pkgs.eintopf}/bin/eintopf";
+        ExecStart = lib.getExe pkgs.lauti;
         WorkingDirectory = "/var/lib/eintopf";
         StateDirectory = "eintopf";
         EnvironmentFile = [ cfg.secrets ];
