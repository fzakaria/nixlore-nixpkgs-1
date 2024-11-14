From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/hebbot: make hebbot package configurable
Date: Thu, 14 Nov 2024 19:08:45 +0000
Message-ID: <355969.patch.5c77f148248d@nixpkgs.nixlore.dev>
In-Reply-To: <355969@nixpkgs.nixlore.dev>
References: <355969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355969/commits/5c77f148248d1ea86201c96aa6671af7c2216e80
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/hebbot.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/hebbot.nix b/nixos/modules/services/matrix/hebbot.nix
index ba676422ca1f..62801b9f72c6 100644
--- a/nixos/modules/services/matrix/hebbot.nix
+++ b/nixos/modules/services/matrix/hebbot.nix
@@ -20,6 +20,14 @@ in
     meta.maintainers = [ lib.maintainers.raitobezarius ];
     options.services.hebbot = {
       enable = mkEnableOption "hebbot";
+      package = mkOption {
+        type = types.package;
+        default = pkgs.hebbot;
+        defaultText = lib.literalExpression "pkgs.hebbot";
+        description = ''
+          hebbot package to use.
+        '';
+      };
       botPasswordFile = mkOption {
         type = types.path;
         description = ''
@@ -61,7 +69,7 @@ in
 
         script = ''
           export BOT_PASSWORD="$(cat $CREDENTIALS_DIRECTORY/bot-password-file)"
-          ${lib.getExe pkgs.hebbot}
+          ${lib.getExe cfg.package}
         '';
 
         serviceConfig = {
