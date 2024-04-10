From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/fzf: ensure fzf init script is evaluated after bash completions and before aliases
Date: Wed, 10 Apr 2024 20:35:48 +0000
Message-ID: <303201.patch.42f4c8e92d23@nixpkgs.nixlore.dev>
In-Reply-To: <303201@nixpkgs.nixlore.dev>
References: <303201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303201/commits/42f4c8e92d236f30695823a34f19c1a2461e11bf
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index 87915934099b..36c410a80958 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -3,7 +3,7 @@
 let
   inherit (lib) maintainers;
   inherit (lib.meta) getExe;
-  inherit (lib.modules) mkIf mkRemovedOptionModule;
+  inherit (lib.modules) mkAfter mkIf mkRemovedOptionModule;
   inherit (lib.options) mkEnableOption mkPackageOption;
   inherit (lib.strings) optionalString;
 
@@ -33,7 +33,7 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
-    programs.bash.interactiveShellInit = ''
+    programs.bash.promptPluginInit = mkAfter ''
       eval "$(${getExe cfg.package} --bash)"
     '';
 
