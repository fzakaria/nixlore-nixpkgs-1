From: "jkuball" <jkuball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Wed, 14 Aug 2024 10:22:30 +0000
Message-ID: <332580.c2288385610@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2288385610
X-GitHub-Login: jkuball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I can add some more observations, but still, I don't know what the root cause is and how to fix it.

I am currently working on building my neovim config as a home manager module which creates a derivation of ~/.config/nvim that looks like a normal lazy configuration, while I am using a neovim from the neovim nightly overlay -- so I don't have any fancy use of nixCats or pkgs.wrapNeovim. Still I have the problem with the nix parser, which is the one with the "No handler for is-not?" error.

I am not doing anything fancy, I am just creating a LazySpec with a dir=/path/to/nix/store, and lazy adds it to the rtp. I have explicitely turned off lazy loading for treesitter, still, it is broken for me.
Looking at the generated derivations for the treesitter grammars, the directory structure looks fine for me, so it is at least not "wrongly installed" or something like that.

Nix parser with the problem:

```
$ tree /nix/store/pm8sxmbfz56xi9747k4aixv7h11g0x38-vimplugin-treesitter-grammar-nix
/nix/store/pm8sxmbfz56xi9747k4aixv7h11g0x38-vimplugin-treesitter-grammar-nix
├── parser
│   └── nix.so -> /nix/store/ggs3cbb75k2721lv79if6i7m06axx2n6-nix-grammar-0.0.0+rev=68d3b79/parser
└── queries
    └── nix
        ├── highlights.scm -> /nix/store/ggs3cbb75k2721lv79if6i7m06axx2n6-nix-grammar-0.0.0+rev=68d3b79/queries/highlights.scm
        ├── injections.scm -> /nix/store/ggs3cbb75k2721lv79if6i7m06axx2n6-nix-grammar-0.0.0+rev=68d3b79/queries/injections.scm
        └── locals.scm -> /nix/store/ggs3cbb75k2721lv79if6i7m06axx2n6-nix-grammar-0.0.0+rev=68d3b79/queries/locals.scm

4 directories, 4 files
```

Working yaml parser:

```
$ tree /nix/store/vabdjdk8qa6q20na9bd493nc9xijylmh-vimplugin-treesitter-grammar-yaml
/nix/store/vabdjdk8qa6q20na9bd493nc9xijylmh-vimplugin-treesitter-grammar-yaml
├── parser
│   └── yaml.so -> /nix/store/nxsrilnvqhmi0m8af3cm3immda7f7zlw-yaml-grammar-0.0.0+rev=7b03fee/parser
└── queries
    └── yaml
        └── highlights.scm -> /nix/store/nxsrilnvqhmi0m8af3cm3immda7f7zlw-yaml-grammar-0.0.0+rev=7b03fee/queries/highlights.scm
```

It is really unclear what went wrong here, but I also think it is better to find a solution to the problem than to just revert to the old behaviour for which I have heard that it is also broken on some parsers.

I happily add more context for my system and try out different versions of nvim and nixpkgs, but I have no pointers on how to fix it myself.

Currently I have locked nixpkgs/nixos-unstable on rev 21008834ed1708bc7b2b112afbe56644f6432619 and neovim-nightly-overlay with rev 67e84c020323a28f33ad4498f022a7b2c67719ad, following nixpkgs, if that helps in any way.
