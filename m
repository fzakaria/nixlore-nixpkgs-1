From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 19:01:24 +0000
Message-ID: <356274.c2483874414@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483874414
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW this also broke [my config](https://github.com/obreitwi/dot_nixos/blob/eeda1885df5fb8c769de75d910544fb273c5a348/modules/home/neovim/treesitter.nix#L10-L29). I currently have to comment out these lines and the [playground](https://github.com/NixOS/nixpkgs/blob/294fb30959cbacb2b136081715d8b57bae234821/pkgs/applications/editors/vim/plugins/overrides.nix#L1847) plugin for my config to compile.
> 
> Currently, my suspicion is that the `origGrammar` attribute is only present for built-in grammars and the current logic cannot yet deal with its absence (in either my custom grammars or other plugins like the ones provided by the neorg team/`playground`).
> 
> Will produce a MRE as soon as I find the time, in the meantime simply [reverting](https://github.com/obreitwi/dot_nixos/blob/eeda1885df5fb8c769de75d910544fb273c5a348/flake.nix#L122) #344849 solved the issue temporarily for me.

origGrammar is available for any grammar that has had `pkgs.neovimUtils.grammarToPlugin` called on it

The set of grammarPlugins is the set of grammars that have had grammarToPlugin called on them, and nothing else should be added to that set.

The problem here was that it discovered an existing (semi) dormant bug in the neorg grammar where they were not doing this properly and then adding something to grammarPlugins that had not been converted yet.

Them not doing this properly has actually caused issues in the past, such as when someone tried to add collating by default to nixpkgs (which I still dont think is a good idea without an easy way to disable it to be fair, because its so easy to do yourself, just put it in a symlinkJoin) but we did not yet know what it was. However this change told me EXACTLY why neorg had been difficult in the past, and thus I have PR'd the fix

This will prevent more people from making the same mistake while making overlays in the future if we dont add more error handling to it. So I feel its probably best left as an error. Maybe with a better error tho

We could do `value.origGrammar or throw "useful message here"` for overlay authors to know what is wrong better?
