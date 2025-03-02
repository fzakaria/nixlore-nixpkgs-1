From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xonsh: add bash completions support
Date: Sun, 02 Mar 2025 04:48:21 +0000
Message-ID: <386311.patch.04a0fa83b618@nixpkgs.nixlore.dev>
In-Reply-To: <386311@nixpkgs.nixlore.dev>
References: <386311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386311/commits/04a0fa83b61879cf6ee2824763f6e9629438534b
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xonsh.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
index 3fcb32db4830..8febb718e1d8 100644
--- a/nixos/modules/programs/xonsh.nix
+++ b/nixos/modules/programs/xonsh.nix
@@ -6,6 +6,7 @@ let
 
   cfg = config.programs.xonsh;
   package = cfg.package.override { inherit (cfg) extraPackages; };
+  bashCompletionPath = "${cfg.bashCompletion.package}/share/bash-completion/bash_completion";
 in
 
 {
@@ -49,6 +50,13 @@ in
           Xontribs and extra Python packages to be available in xonsh.
         '';
       };
+
+      bashCompletion = {
+        enable = lib.mkEnableOption "bash completions for xonsh" // {
+          default = true;
+        };
+        package = lib.mkPackageOption pkgs "bash-completion" { };
+      };
     };
 
   };
@@ -78,6 +86,8 @@ in
               aliases['ls'] = _ls_alias
           del _ls_alias
 
+      ${lib.optionalString cfg.bashCompletion.enable "$BASH_COMPLETIONS = '${bashCompletionPath}'"}
+
       ${cfg.config}
     '';
 
