From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/hebbot: make hebbot package configurable
Date: Thu, 13 Feb 2025 09:47:01 +0000
Message-ID: <381695.patch.e64044fabafe@nixpkgs.nixlore.dev>
In-Reply-To: <381695@nixpkgs.nixlore.dev>
References: <381695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381695/commits/e64044fabafe599b8e230c0e6f6b0d376e19300e
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credit: @phaer
---
 nixos/modules/services/matrix/hebbot.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/hebbot.nix b/nixos/modules/services/matrix/hebbot.nix
index ba676422ca1f..07a473813d76 100644
--- a/nixos/modules/services/matrix/hebbot.nix
+++ b/nixos/modules/services/matrix/hebbot.nix
@@ -20,6 +20,7 @@ in
     meta.maintainers = [ lib.maintainers.raitobezarius ];
     options.services.hebbot = {
       enable = mkEnableOption "hebbot";
+      package = lib.mkPackageOption pkgs "hebbot" {};
       botPasswordFile = mkOption {
         type = types.path;
         description = ''
@@ -61,7 +62,7 @@ in
 
         script = ''
           export BOT_PASSWORD="$(cat $CREDENTIALS_DIRECTORY/bot-password-file)"
-          ${lib.getExe pkgs.hebbot}
+          ${lib.getExe cfg.package}
         '';
 
         serviceConfig = {
