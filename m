From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 27 Nov 2024 22:42:11 +0000
Message-ID: <352277.c2504932763@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2504932763
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not a fan of `nvimSkipModule`, it creates nixpkgs-specific busywork. I am afraid it makes contributing harder. It's one more thing to learn after the updater and so on. Maybe we should just skip the lua test for those plugins ?
> 
> I am afraid of the overhead of the mechanism, the false positives (as we could witness recently in the blink with cmp.nvim sources and so on).
> 

This is akin to `disabledTests` in python land and skipping through `checkFlags` in rust. There will be plenty of examples and documentation in the codebase to understand its mechanism. It's pretty straight forward what to pass in the derivation from the console output, too.

> Testing a plugin can be a checkPhase
> 
> ```
> nvim +'lua require'toto'.setup(); vim.cmd[[TotoCmd]] ' -e +quitall!
> ```
> 
> It's more robust than the lua check, without needing the extra scripts, dealing with optional dependencies etc. It makes contributing harder as well but requires less specific nix knowledge.
> 
> As a sie effect, it may help people understand why the `setup` convention comes [from the devil](https://mrcjkb.dev/posts/2023-08-22-setup.html)

I had ideas for expanding with setup calls and the vimCommandCheck to test actual commands and whether they work too, in the future.
