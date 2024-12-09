From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fzf: remove the unnecessary mkIf
Date: Mon, 09 Dec 2024 00:10:33 +0000
Message-ID: <363415.patch.077c3cb19d9b@nixpkgs.nixlore.dev>
In-Reply-To: <363415@nixpkgs.nixlore.dev>
References: <363415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363415/commits/077c3cb19d9b2ca0e2ca87765b38961bbfc03cfe
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index b9258ab1e505..efebf503c6df 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -12,7 +12,7 @@ in
   };
 
   config = lib.mkIf (cfg.keybindings || cfg.fuzzyCompletion) {
-    environment.systemPackages = lib.mkIf (cfg.keybindings || cfg.fuzzyCompletion) [ pkgs.fzf ];
+    environment.systemPackages = [ pkgs.fzf ];
 
     programs = {
       # load after programs.bash.completion.enable
