From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/weechat: Allow switching between TUI and headless mode
Date: Sat, 14 Dec 2024 16:26:33 +0000
Message-ID: <365208.patch.36c5aed6d306@nixpkgs.nixlore.dev>
In-Reply-To: <365208@nixpkgs.nixlore.dev>
References: <365208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365208/commits/36c5aed6d306b5d56c41df750035e57dec5f0f90
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weechat can run in TUI or headless mode. Introduce the option
`headless` for specifying that. Based on the setting, it configures
the appropriate binary in the `binary` option and it also configures the
systemd unit accordingly. `headless` is disabled by default.

This doesn't change the current behaviour.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/weechat.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index 316c45229243..9c975336315a 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -29,10 +29,19 @@ in
     binary = lib.mkOption {
       type = lib.types.path;
       description = "Binary to execute.";
-      default = "${cfg.package}/bin/weechat";
+      default =
+        if (!cfg.headless) then "${cfg.package}/bin/weechat" else "${cfg.package}/bin/weechat-headless";
       defaultText = lib.literalExpression ''"''${cfg.package}/bin/weechat"'';
       example = lib.literalExpression ''"''${cfg.package}/bin/weechat-headless"'';
     };
+
+    headless = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Allows specifying if weechat should run in TUI or headless mode.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -56,18 +65,22 @@ in
 
     systemd.services.weechat = {
       serviceConfig = {
+        Type = "simple";
         User = "weechat";
         Group = "weechat";
+        ExecStart = lib.mkIf (cfg.headless) "${cfg.binary} --dir ${cfg.root} --stdout";
         StateDirectory = lib.mkIf (cfg.root == "/var/lib/weechat") "weechat";
         StateDirectoryMode = 750;
         RemainAfterExit = "yes";
       };
-      script = "exec ${config.security.wrapperDir}/screen -Dm -S ${cfg.sessionName} ${cfg.binary} --dir ${cfg.root}";
+      script =
+        lib.mkIf (!cfg.headless)
+          "exec ${config.security.wrapperDir}/screen -Dm -S ${cfg.sessionName} ${cfg.binary} --dir ${cfg.root}";
       wantedBy = [ "multi-user.target" ];
       wants = [ "network.target" ];
     };
 
-    security.wrappers.screen = {
+    security.wrappers.screen = lib.mkIf (!cfg.headless) {
       setuid = true;
       owner = "root";
       group = "root";
