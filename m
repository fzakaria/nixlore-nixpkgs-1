From: =?utf-8?q?Sebastian_W=C3=A5linder?= <s.walinder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add option to change package in LanguageTool server
Date: Wed, 31 Jan 2024 13:19:50 +0000
Message-ID: <285271.patch.fb0e1d96d59d@nixpkgs.nixlore.dev>
In-Reply-To: <285271@nixpkgs.nixlore.dev>
References: <285271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285271/commits/fb0e1d96d59d2f88a89a22e4adb97c8bab5bd1da
X-GitHub-Login: walseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/languagetool.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
index 9adf792373b5..452a14b3ae72 100644
--- a/nixos/modules/services/misc/languagetool.nix
+++ b/nixos/modules/services/misc/languagetool.nix
@@ -9,6 +9,8 @@ in {
   options.services.languagetool = {
     enable = mkEnableOption (mdDoc "the LanguageTool server");
 
+    package = mkPackageOption pkgs "LanguageTool server" { };
+
     port = mkOption {
       type = types.port;
       default = 8081;
@@ -66,7 +68,7 @@ in {
         SystemCallFilter = [ "@system-service" "~ @privileged" ];
         ProtectHome = "yes";
         ExecStart = ''
-          ${pkgs.languagetool}/bin/languagetool-http-server \
+          ${cfg.package}/bin/languagetool-http-server \
             --port ${toString cfg.port} \
             ${optionalString cfg.public "--public"} \
             ${optionalString (cfg.allowOrigin != null) "--allow-origin ${cfg.allowOrigin}"} \
