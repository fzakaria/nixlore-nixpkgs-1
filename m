From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/privatebin: fix defaultText
Date: Sun, 02 Feb 2025 23:01:17 +0000
Message-ID: <378964.patch.bbae05deac2f@nixpkgs.nixlore.dev>
In-Reply-To: <378964@nixpkgs.nixlore.dev>
References: <378964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378964/commits/bbae05deac2fb7d255e8efcbf2f50ad7f3803831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/privatebin.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
index ea1d9933d0b7..0d780a39a8fc 100644
--- a/nixos/modules/services/web-apps/privatebin.nix
+++ b/nixos/modules/services/web-apps/privatebin.nix
@@ -52,7 +52,7 @@ in
     group = lib.mkOption {
       type = lib.types.str;
       default = if cfg.enableNginx then "nginx" else defaultGroup;
-      defaultText = "If `services.privatebin.enableNginx` is true then `nginx` else ${defaultGroup}";
+      defaultText = lib.literalExpression "if config.services.privatebin.enableNginx then \"nginx\" else \"${defaultGroup}\"";
       description = ''
         Group under which privatebin runs. It is best to set this to the group
         of whatever webserver is being used as the frontend.
@@ -139,7 +139,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-
     services.privatebin.settings = {
       main = lib.mkDefault { };
       model.class = lib.mkDefault "Filesystem";
