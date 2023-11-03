From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yazi: add shell integration options
Date: Fri, 03 Nov 2023 06:30:45 +0000
Message-ID: <265159.patch.6ca532cdcfc9@nixpkgs.nixlore.dev>
In-Reply-To: <265159@nixpkgs.nixlore.dev>
References: <265159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265159/commits/6ca532cdcfc91d8f509573f5069cf165bfbf9182
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/yazi.nix | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
index 973f5c0122c2..adfafd43636e 100644
--- a/nixos/modules/programs/yazi.nix
+++ b/nixos/modules/programs/yazi.nix
@@ -6,11 +6,39 @@ let
   settingsFormat = pkgs.formats.toml { };
 
   names = [ "yazi" "theme" "keymap" ];
+
+  bashSetCwd = ''
+    function ya() {
+      tmp="$(mktemp -t "yazi-cwd.XXXXX")"
+      yazi --cwd-file="$tmp"
+      if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
+        cd -- "$cwd"
+      fi
+      rm -f -- "$tmp"
+    }
+  '';
+
+  fishSetCwd = ''
+    function ya
+      set tmp (mktemp -t "yazi-cwd.XXXXX")
+      yazi --cwd-file="$tmp"
+      if set cwd (cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
+        cd -- "$cwd"
+      end
+      rm -f -- "$tmp"
+    end
+  '';
 in
 {
   options.programs.yazi = {
     enable = lib.mkEnableOption (lib.mdDoc "yazi terminal file manager");
 
+    enableBashIntegration = lib.mkEnableOption (lib.mdDoc "setting current working dir in bash on exit");
+
+    enableFishIntegration = lib.mkEnableOption (lib.mdDoc "setting current working dir in fish on exit");
+
+    enableZshIntegration = lib.mkEnableOption (lib.mdDoc "setting current working dir in zsh on exit");
+
     package = lib.mkPackageOptionMD pkgs "yazi" { };
 
     settings = lib.mkOption {
@@ -44,6 +72,12 @@ in
         })
         names);
     };
+
+    programs = {
+      bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration bashSetCwd;
+      fish.interactiveShellInit = lib.mkIf cfg.enableFishIntegration bashSetCwd;
+      zsh.interactiveShellInit = lib.mkIf cfg.enableZshIntegration bashSetCwd;
+    };
   };
   meta = {
     maintainers = with lib.maintainers; [ linsui ];
