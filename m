From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vimPlugins.elixir-tools-nvim: add plenary dependency and check
Date: Wed, 09 Oct 2024 03:43:34 +0000
Message-ID: <347398.patch.296828417923@nixpkgs.nixlore.dev>
In-Reply-To: <347398@nixpkgs.nixlore.dev>
References: <347398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347398/commits/2968284179238a2cc93d9d488db0485b473d8813
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index f4fbcf7c9f20..d293c4f6ed68 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -912,9 +912,11 @@ in
   });
 
   elixir-tools-nvim = super.elixir-tools-nvim.overrideAttrs {
+    dependencies = with self; [ plenary-nvim ];
     fixupPhase = ''
       patchShebangs $(find $out/bin/ -type f -not -name credo-language-server)
     '';
+    nvimRequireCheck = "elixir";
   };
 
   executor-nvim = super.executor-nvim.overrideAttrs {
