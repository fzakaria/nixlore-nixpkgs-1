From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Sun, 08 Sep 2024 18:16:56 +0000
Message-ID: <339076.c2336777138@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2336777138
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build --show-trace .
warning: Git tree '/home/birdee/birdeeSystems' is dirty
warning: updating lock file '/home/birdee/birdeeSystems/flake.lock':
• Updated input 'nixpkgsNV':
    'github:nixos/nixpkgs/b833ff01a0d694b910daca6e2ff4a3f26dee478c' (2024-09-01)
  → 'git+file:/home/birdee/temp/nixpkgs?branch=fix-treesitter-duplicate-grammar&ref=refs/heads/fix-treesitter-duplicate-grammar&rev=a3fe631e5218a66065fc9bef63f7569e8f746f19' (2024-09-08)
warning: Git tree '/home/birdee/birdeeSystems' is dirty
trace: error: found duplicate grammars (norg-grammar-0.20.4 and norg-grammar-0.0.0+rev=aa1a1a7). use '.filterOutGrammars' to filter out duplicates
example: 'vimPlugins.nvim-treesitter.withAllGrammars.filterOutGrammars (e: e.meta.name == "norg-grammar-0.20.4")'
```

```(pkgs.vimPlugins.nvim-treesitter.withAllGrammars.filterOutGrammars (e: e.meta.name == "norg-grammar-0.20.4"))```


```
       error: attribute 'filterOutGrammars' missing

       at /nix/store/02fnqlyy2l8rncav1s5hnfpk06gswpw3-source/common/birdeevim/default.nix:294:10:

          293|         nvim-treesitter-textobjects
          294|         (pkgs.vimPlugins.nvim-treesitter.withAllGrammars.filterOutGrammars (e: e.meta.name == "norg-grammar-0.20.4"))
             |          ^
          295|       ];
```

Let me try pulling it directly from your github I guess on that branch rather than cloning it first but it doesnt seem to work

EDIT: yeah, still no. Still doesnt work when pulling it direcctly from github on that branch ```nixpkgsNV.url = "github:PerchunPak/nixpkgs/fix-treesitter-duplicate-grammar";``` You didnt expose the method correctly
