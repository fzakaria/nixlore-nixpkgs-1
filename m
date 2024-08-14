From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Wed, 14 Aug 2024 03:02:32 +0000
Message-ID: <332580.c2287745101@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2287745101
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly, it still works in nixCats?

I talked with a guy who was having an issue with pkgs.wrapNeovim

[this was his config](https://codeberg.org/comrade/neovim-flake)

I had to remove the substitutor stuff and also fix an input url to get his config to build on my machine, but when I did, it reliably reproduced the error every time I visited his flake.nix file. It throws on EVERY keyboard input in that file. Very annoying.

I took a fairly extensive look and couldnt figure it out, but decided to swap in his dependencies into a nixCats template just to see if it was something I needed to fix asap too.

It worked flawlessly again. no errors whatsoever when I moved his dependencies into the fields for them in the default nixCats template

We were confused for a while, but I think I figured out why treesitter grammars still work just fine in nixCats but not in pkgs.wrapNeovim, at least not when nvim-treesitter is lazy loaded (but with the grammars still in start, as resolved by neovimUtils.packDir) (and they can still find their queries just fine, they dont seem to need this to be able to find them)

https://github.com/BirdeeHub/nixCats-nvim/blob/df8e6a6bee79e68feea4a873bc5b6247382cd157/nix/builder/vim-pack-dir.nix#L86

Here, in the process of consolidating the treesitter grammars to make it easier to add them to rtp when doing the lazy.nvim wrapper, and to not spam my debug info commands, I think I accidentally undid this exact change, completely as a byproduct of consolidating them XD

I think the issue is it can still find them the other way, and now it finds them twice or something? Honestly I have no idea what the heck is up with it but I dodged a bullet because treesitter grammar changes are one of the only things in nixCats that arent under my direct control, along with which neovim-unwrapped is used, and the location of the ruby env directory in nixpkgs

I do know that when you load treesitter grammars after the builtin ones in rtp you get conflicts, but in this case, these are still first, and yet still error.
