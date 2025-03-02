From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dendrite: rename settings.sync_api.search.enable option to settings.sync_api.search.enabled
Date: Sun, 02 Mar 2025 14:49:22 +0000
Message-ID: <386393.patch.e7348801ed01@nixpkgs.nixlore.dev>
In-Reply-To: <386393@nixpkgs.nixlore.dev>
References: <386393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386393/commits/e7348801ed015df9771dce5531d2f7c8b7565660
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/dendrite.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index 2f17bb9f0727..290e76038025 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -211,7 +211,7 @@ in
           };
         };
         options.sync_api.search = {
-          enable = lib.mkEnableOption "Dendrite's full-text search engine";
+          enabled = lib.mkEnableOption "Dendrite's full-text search engine";
           index_path = lib.mkOption {
             type = lib.types.str;
             default = "${workingDir}/searchindex";
@@ -287,6 +287,13 @@ in
           nix-shell -p dendrite --command "generate-keys --tls-cert server.crt --tls-key server.key"
         '';
       }
+      {
+        assertion = !(cfg.settings.sync_api.search ? enable);
+        message = ''
+          The `services.dendrite.settings.sync_api.search.enable` option
+          has been renamed to `services.dendrite.settings.sync_api.search.enabled`.
+        '';
+      }
     ];
 
     systemd.services.dendrite = {
