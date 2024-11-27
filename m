From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 27 Nov 2024 22:24:11 +0000
Message-ID: <352277.c2504897897@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2504897897
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not a fan of `nvimSkipModule`

Before require-no-failures (all require checks must pass, instead of only one of them), we had ~200 false positives.

> it creates nixpkgs-specific busywork. I am afraid it makes contributing harder. It's one more thing to learn after the updater and so on.

Most of the people don't read docs and just use `python update.py --help` (just look at how many PRs were created without changing `generated.nix`). In case of anything, we will guide one what additional changes they have to do.

> Maybe we should just skip the lua test for those plugins ?

That would do a false positive if plugin will add some required dependency in the future.

> Testing a plugin can be a checkPhase
>
> ```
> nvim +'lua require'toto'.setup(); vim.cmd[[TotoCmd]] ' -e +quitall!
> ```

Great! We should add this too, but I am afraid it won't work for all neovim plugins (not everything has a `.setup` function, but every lua plugin can be checked using `require`). Also, what to do if plugin has a mandatory config?
