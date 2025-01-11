From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tmux: add package option
Date: Sat, 11 Jan 2025 17:51:38 +0000
Message-ID: <372994.patch.d94c92e07dcb@nixpkgs.nixlore.dev>
In-Reply-To: <372994@nixpkgs.nixlore.dev>
References: <372994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372994/commits/d94c92e07dcb7555a77fb152ec58cfc86668697f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/modules/programs/tmux.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
index fe7a2789f71b..0fcf75d75c1a 100644
--- a/nixos/modules/programs/tmux.nix
+++ b/nixos/modules/programs/tmux.nix
@@ -8,6 +8,7 @@
 let
   inherit (lib)
     mkOption
+    mkPackageOption
     mkIf
     types
     optionalString
@@ -87,6 +88,8 @@ in
         relatedPackages = [ "tmux" ];
       };
 
+      package = mkPackageOption pkgs "tmux" { };
+
       aggressiveResize = mkOption {
         default = false;
         type = types.bool;
@@ -224,7 +227,7 @@ in
     environment = {
       etc."tmux.conf".text = tmuxConf;
 
-      systemPackages = [ pkgs.tmux ] ++ cfg.plugins;
+      systemPackages = [ cfg.package ] ++ cfg.plugins;
 
       variables = {
         TMUX_TMPDIR = lib.optional cfg.secureSocket ''''${XDG_RUNTIME_DIR:-"/run/user/$(id -u)"}'';
