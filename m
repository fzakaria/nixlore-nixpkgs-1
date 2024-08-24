From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Sat, 24 Aug 2024 09:43:21 +0000
Message-ID: <319233.c2308275740@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2308275740
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephen-huan `nixpkgs-review` also doesn't detect any rebuilds, which means Nix doesn't detect any rebuilds

![image](https://github.com/user-attachments/assets/8a674513-5de4-4307-9875-68f35051739f)

I also manually rebuilt `vimPlugins.nvim-treesitter.withAllGrammars` and don't see any difference in generated file structure:
```
~/dev/nixpkgs @67602af1d270 ❯ git checkout upstream/master
~/dev/nixpkgs @67602af1d270 ❯ nix build .#vimPlugins.nvim-treesitter.withAllGrammars --rebuild
~/dev/nixpkgs @67602af1d270 ❯ tree result/ | sha256sum
555a37a8ccf7bd18ff6fccbc148256b8579a865c66edd1eeb147f8ebc420d5db  -
~/dev/nixpkgs @67602af1d270 ❯ rm result
~/dev/nixpkgs @67602af1d270 ❯ git cherry-pick 54f33c58c45e4677699162dbd864adfd363377e1
[detached HEAD 6a9bc3fa9706] vimPlugins.nvim-treesitter: collate grammars
 Author: Stephen Huan <stephen.huan@cgdct.moe>
 Date: Wed Jun 12 01:43:57 2024 -0400
 1 file changed, 16 insertions(+), 2 deletions(-)
~/dev/nixpkgs @6a9bc3fa9706 ❯ nix build .#vimPlugins.nvim-treesitter.withAllGrammars --rebuild
~/dev/nixpkgs @6a9bc3fa9706 ❯ tree result/ | sha256sum
555a37a8ccf7bd18ff6fccbc148256b8579a865c66edd1eeb147f8ebc420d5db  -
```
