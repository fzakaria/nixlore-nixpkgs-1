From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 18:38:12 +0000
Message-ID: <356274.c2483830545@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483830545
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add a check to it, but it would require filtering the whole list a second time.

We could map to

```nix
nvimGrammars = builtins.filter (v: v != null) (lib.mapAttrsToList (name: value: value.origGrammar or null) vimPlugins.nvim-treesitter.grammarPlugins);
```

But at the same time, it doesnt seem to unreasonable to require that if people are to add to the list of grammarPlugins, that they should add items that have been passed through grammarToPlugin, and this enforces that, which is maybe good. Because Im pretty sure this was the source of some of the prior bugs with said overlay, such as it breaking when collated.

So Im not sure if such a check is actually required, they should just accept the PR when they see it and all will be well. So I personally am in favor of leaving it as is without adding extra error handling to it.

I personally like this actually:

```nix
nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar or builtins.throw "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first") vimPlugins.nvim-treesitter.grammarPlugins;
```
