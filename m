From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fzf: add fish support
Date: Mon, 09 Dec 2024 00:10:34 +0000
Message-ID: <363415.patch.a47317817d96@nixpkgs.nixlore.dev>
In-Reply-To: <363415@nixpkgs.nixlore.dev>
References: <363415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363415/commits/a47317817d96a7e4136b782d84e710ff4cc8b585
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index efebf503c6df..dace24e91212 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -32,6 +32,10 @@ in
 
         ohMyZsh.plugins = lib.mkIf config.programs.zsh.ohMyZsh.enable [ "fzf" ];
       };
+
+      fish.interactiveShellInit = lib.optionalString cfg.keybindings ''
+        source ${pkgs.fzf}/share/fzf/key-bindings.fish
+      '';
     };
   };
 
