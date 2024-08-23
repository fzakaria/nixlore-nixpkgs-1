From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Fri, 23 Aug 2024 13:24:14 +0000
Message-ID: <332580.c2307089882@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2307089882
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what I meant by ` Nix just puts files where neovim expects them, see :h treesitter.` is that nix knowledge is not needed to diagnose the issue, just to fix the issue so dont let it stop you from investigating.  Once we know the issue, we can help with the nixpkgs part.

> Have you attempted to reproduce the bug?

I did not because I know from experience that neovim + treesitter issues are 90% misconfiguration. It's not robust at all, one little misconfiguration and it blows up, which is why it's still experimental (I dont blame users, it's the ecosystem that need to make it easier).
For instance your initial message mentions `with the nix grammar it messes with markdown/inline_markdown` but you dont need to install the `inline_markdown` grammar, it's builtins with neovim https://github.com/NixOS/nixpkgs/blob/2987ca5488c454724433d003f527680166373a41/pkgs/by-name/ne/neovim-unwrapped/package.nix#L92 ! 

So I think you override the builtins queries with more recent ones, the mismatch generates the error. Before https://github.com/NixOS/nixpkgs/pull/321550, one had mismatched libraries and queries but it was less likely to blow up (how neovim leverage queries change more frequently).
In the end I did try a short test but I could not break anything (I am on nightly neovim, which should be why). 
My guess is that you are using stable neovim (0.10) ? 
and the problem is that nixpkgs follows the development version of nvim-treesitter so it works only with neovim nightly.

It's a quick guess so I might be wrong (you could try nightly neovim see if it fixes your error https://github.com/nix-community/neovim-nightly-overlay).

 In case I guessed correclty, nixpkgs should package the last version of nvim-treesitter compatible with neovim 0.10 (and it's indeed a flaw in nixpkgs, but not the incriminated PR).
