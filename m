From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Mon, 25 Nov 2024 14:12:03 +0000
Message-ID: <352277.c2498129044@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2498129044
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I implemented my proposal in [PerchunPak@5ebf597](https://github.com/PerchunPak/nixpkgs/commit/5ebf597df41988d52259fb2f22973388862029fd) (`# ignore` means we need an option to ignore some modules from require check), which caught additional ~200 failures (including #358924). Though this PR is good enough, we can continue improving it later if you don't want to work on this rn (just add my general changes of `neovim-require-check-hook.sh` and `overrides.nix` from that commit to here)

I have a local branch currently for the require no failures and allow ignoring modules. https://github.com/NixOS/nixpkgs/compare/master...khaneliman:nixpkgs:neovim-require-check I've just been trying to work through refining the matching logic and errors. But, I didn't want to experiment in this branch so I've been doing in there and picking commits that work here.

It does look like the tweak to the find query might help with some of the issues I had found before. 

```diff
        elif [[ "$lua_file" =~ lua/(.*)\.lua$ ]]; then
        elif [[ ! "$lua_file" =~ ^lua/telescope/_extensions/(.+)\.lua && ! "$lua_file" =~ ^lua/lualine/(.+)\.lua && "$lua_file" =~ ^lua/(.*)\.lua$ ]]; then
```

This change intrigues me... part of me likes not having to go through and parse optional lualine / telescope dependencies. But, I am not certain it wouldn't have unintended side effects for telescope / lualine plugins.

>just add my general changes of `neovim-require-check-hook.sh` and `overrides.nix` from that commit to here

I'd recommend just adding dependencies in a separate PR to master so they don't have to wait for the staging cycles. 

> Though this PR is good enough, we can continue improving it later if you don't want to work on this rn

I am thinking of cherry picking the skipModule and matching changes to this PR so that we at least refined the detection mechanism and allow setting up skipping modules while we're graceful about failures. This would give us time to go through all the plugins and carefully refine their requires/skips before we "flip the switch" to requiring no failures.
