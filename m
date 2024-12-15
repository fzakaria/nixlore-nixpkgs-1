From: "useranon350" <useranon350@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zsh: Add a program option toggling substring search
Date: Sun, 15 Dec 2024 15:07:33 +0000
Message-ID: <365386.patch.b7f4bedff5d2@nixpkgs.nixlore.dev>
In-Reply-To: <365386@nixpkgs.nixlore.dev>
References: <365386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365386/commits/b7f4bedff5d2e521db00644c62e64f358e951998
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../zsh/zsh-history-substring-search.nix      | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/zsh/zsh-history-substring-search.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d3963d6114cc..9bcc5366b987 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -347,6 +347,7 @@
   ./programs/zsh/zsh-autoenv.nix
   ./programs/zsh/zsh-autosuggestions.nix
   ./programs/zsh/zsh-syntax-highlighting.nix
+  ./programs/zsh/zsh-history-substring-search.nix
   ./programs/zsh/zsh.nix
   ./rename.nix
   ./security/acme
diff --git a/nixos/modules/programs/zsh/zsh-history-substring-search.nix b/nixos/modules/programs/zsh/zsh-history-substring-search.nix
new file mode 100644
index 000000000000..f5a4623eb10d
--- /dev/null
+++ b/nixos/modules/programs/zsh/zsh-history-substring-search.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.zsh.history-substring-search;
+in
+{
+  options = {
+    programs.zsh.history-substring-search = {
+      enable = lib.mkEnableOption "zsh-history-substring-search";
+      package = lib.mkPackageOption pkgs "zsh-history-substring-search" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    programs.zsh.interactiveShellInit = ''
+      source ${cfg.package}/share/zsh-history-substring-search/zsh-history-substring-search.zsh
+    '';
+  };
+}
