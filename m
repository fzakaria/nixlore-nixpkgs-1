From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 27 Nov 2024 21:55:28 +0000
Message-ID: <352277.c2504856877@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2504856877
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a fan of `nvimSkipModule`, it creates nixpkgs-specific busywork. I am afraid it makes contributing harder. It's one more thing to learn after the updater and so on. Maybe we should just skip the lua test for those plugins ?

I am afraid of the overhead of the mechanism, the false positives (as we could witness recently in the blink with cmp.nvim sources and so on). 

Testing a plugin can be a checkPhase
```
nvim +'lua require'toto'.setup(); vim.cmd[[TotoCmd]] ' -e +quitall!
```
It's more robust than the lua check, without needing the extra scripts, dealing with optional dependencies etc.
It makes contributing harder as well but requires less specific nix knowledge. 

As a sie effect, it may help people understand why the `setup` convention comes [from the devil](https://mrcjkb.dev/posts/2023-08-22-setup.html)
