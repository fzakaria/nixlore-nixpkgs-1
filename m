From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vimPlugins.remote-nvim-nvim: dontPatchShebangs
Date: Fri, 20 Dec 2024 18:47:51 +0000
Message-ID: <366898.patch.6653c164257d@nixpkgs.nixlore.dev>
In-Reply-To: <366898@nixpkgs.nixlore.dev>
References: <366898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366898/commits/6653c164257d6b878758b77fc8bb51e9eaf29a0b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brought up in https://github.com/nix-community/nixvim/issues/2669
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 624c0df23e50..ebf03a88b777 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2491,6 +2491,7 @@ in
   };
 
   remote-nvim-nvim = super.remote-nvim-nvim.overrideAttrs {
+    dontPatchShebangs = true;
     dependencies = with self; [
       nui-nvim
       plenary-nvim
