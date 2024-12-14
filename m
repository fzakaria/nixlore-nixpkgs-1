From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/weechat: Introduce package option
Date: Sat, 14 Dec 2024 16:26:32 +0000
Message-ID: <365208.patch.8ef264f0a9f7@nixpkgs.nixlore.dev>
In-Reply-To: <365208@nixpkgs.nixlore.dev>
References: <365208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365208/commits/8ef264f0a9f705a869887f931ddfe2824275c3b2
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow specifying a custom weechat package.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/weechat.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index df6eadeb5e6d..316c45229243 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -12,6 +12,8 @@ in
   options.services.weechat = {
     enable = lib.mkEnableOption "weechat";
 
+    package = lib.mkPackageOption pkgs "weechat" { };
+
     root = lib.mkOption {
       description = "Weechat state directory.";
       type = lib.types.path;
@@ -27,9 +29,9 @@ in
     binary = lib.mkOption {
       type = lib.types.path;
       description = "Binary to execute.";
-      default = "${pkgs.weechat}/bin/weechat";
-      defaultText = lib.literalExpression ''"''${pkgs.weechat}/bin/weechat"'';
-      example = lib.literalExpression ''"''${pkgs.weechat}/bin/weechat-headless"'';
+      default = "${cfg.package}/bin/weechat";
+      defaultText = lib.literalExpression ''"''${cfg.package}/bin/weechat"'';
+      example = lib.literalExpression ''"''${cfg.package}/bin/weechat-headless"'';
     };
   };
 
