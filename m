From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Outdated {neo}vimPlugins
Date: Wed, 27 Nov 2024 21:42:30 +0000
Message-ID: <359498.c2504815926@nixpkgs.nixlore.dev>
In-Reply-To: <359498@nixpkgs.nixlore.dev>
References: <359498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359498#issuecomment-2504815926
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope, that when I will rewrite pluginupdate.py, I could check whether a repository is archived and throw a warning.

I wonder if you would need an API key for that. See https://github.com/NixOS/nixpkgs/pull/90257  for previous attempts. IIRC, the choice was made to not require the usage of an github token. 

Now I would like to have the licence and even better the plugin description. One hackish way to do that would be to add another overlay "metadata.nix". This way you can regenerate only generated.nix or if you have a token both generated.nix and metadata.nix. In terms of eval it's still a perf hit.

Back to this MR, if only we had cache hits statistics that would make the job a lot easier ! I myself have a minimalistic approach regarding nix vim plugins: I install only fondamental or complex plugins via nix and install small simple ones via https://github.com/nvim-neorocks/rocks.nvim. I find installing vim plugins via nix a bit too complex for most plugins which are simple and developed dynamically.
I am sympathetic to the idea of removing some plugins but that feels like a huge task since we dont know which ones are used. Worst case we could revert a removal.
One idea I fancy but no one seems interested to maintain is maybe to provide an exhaustive nix-community/vim-plugins overlay (or even in the neovim-nightly repo) and keep in nixpkgs only popular plugins with > X stars (X ~ 10 ?).

To sum up, I will follow the decision of the other maintainers :)
