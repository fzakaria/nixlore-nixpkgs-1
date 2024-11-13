From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pay-respects: init module
Date: Wed, 13 Nov 2024 16:00:09 +0000
Message-ID: <355694.patch.a1af0bc1374a@nixpkgs.nixlore.dev>
In-Reply-To: <355694@nixpkgs.nixlore.dev>
References: <355694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355694/commits/a1af0bc1374a4dfeccb8cffc5d4bebe55c5c9282
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 nixos/modules/programs/pay-respects.nix       | 56 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 nixos/modules/programs/pay-respects.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 000df6e978b4..b6af5c9ce25e 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -115,6 +115,8 @@
 
 - [Eintopf](https://eintopf.info), a community event and calendar web application. Available as [services.eintopf](options.html#opt-services.eintopf.enable).
 
+- [`pay-respects`](https://codeberg.org/iff/pay-respects), a terminal command correction program, alternative to `thefuck`, written in Rust. Available as [programs.pay-respects](options.html#opt-programs.pay-respects).
+
 - [Radicle](https://radicle.xyz), an open source, peer-to-peer code collaboration stack built on Git. Available as [services.radicle](#opt-services.radicle.enable).
 
 - [ddns-updater](https://github.com/qdm12/ddns-updater), a service with a WebUI to update DNS records periodically for many providers. Available as [services.ddns-updater](#opt-services.ddns-updater.enable).
diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
new file mode 100644
index 000000000000..a3fdcf5b8848
--- /dev/null
+++ b/nixos/modules/programs/pay-respects.nix
@@ -0,0 +1,56 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    maintainers
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+  inherit (types) str;
+  cfg = config.programs.pay-respects;
+
+  initScript =
+    shell:
+    if (shell != "fish") then
+      ''
+        eval $(${getExe pkgs.pay-respects} ${shell} --alias ${cfg.alias})
+      ''
+    else
+      ''
+        ${getExe pkgs.pay-respects} ${shell} --alias ${cfg.alias} | source
+      '';
+in
+{
+  options = {
+    programs.pay-respects = {
+      enable = mkEnableOption "pay-respects, an app which corrects your previous console command";
+
+      alias = mkOption {
+        default = "f";
+        type = str;
+        description = ''
+          `pay-respects` needs an alias to be configured.
+          The default value is `f`, but you can use anything else as well.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.pay-respects ];
+
+    programs = {
+      bash.interactiveShellInit = initScript "bash";
+      fish.interactiveShellInit = mkIf config.programs.fish.enable initScript "fish";
+      zsh.interactiveShellInit = mkIf config.programs.zsh.enable initScript "zsh";
+    };
+  };
+  meta.maintainers = with maintainers; [ sigmasquadron ];
+}
