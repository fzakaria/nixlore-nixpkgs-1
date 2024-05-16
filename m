From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.animations-nvim: update overrides
Date: Thu, 16 May 2024 10:24:45 +0000
Message-ID: <307026.c2114823200@nixpkgs.nixlore.dev>
In-Reply-To: <307026@nixpkgs.nixlore.dev>
References: <307026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307026#issuecomment-2114823200
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue: https://github.com/NixOS/nixpkgs/issues/312050

This PR doesn't yet solve the issue with animation-nvim. To reproduce it, include `animation-nvim` in your vim plugins, rebuild with this PR, and run `nvim --cmd "lua require 'animations'"`. Output in nvim:
```
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...ovimPackages/start/animation.nvim/lua/animation/init.lua:1: module 'middl
eclass' not found:
        no field package.preload['middleclass']
        no file '/nix/store/yvnliax3mvk269719424q5hsm9p14agw-luajit-2.1.1693350652-env/share/lua/5.1/mi
ddleclass.lua'
        no file '/nix/store/yvnliax3mvk269719424q5hsm9p14agw-luajit-2.1.1693350652-env/share/lua/5.1/mi
ddleclass/init.lua'
        no file '/nix/store/yvnliax3mvk269719424q5hsm9p14agw-luajit-2.1.1693350652-env/lib/lua/5.1/midd
leclass.so'
stack traceback:
        [C]: in function 'require'
        ...ovimPackages/start/animation.nvim/lua/animation/init.lua:1: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
```

Looks like the original middleclass is owned by kikito (https://github.com/kikito/middleclass) and this is what `luaPackages.middleclass` refers to.
The nvim plugin developer anuvyklack who made windows-nvim forked middleclass (https://github.com/anuvyklack/middleclass) which [adds the ability to use middleclass with nvim](https://github.com/anuvyklack/middleclass?tab=readme-ov-file#notes-about-this-fork)

The [diff](https://github.com/kikito/middleclass/compare/master...anuvyklack:middleclass:master) between the original and the forked middleclass is only middleclass.lua being renamed to lua/middleclass.lua and a new file middleclass.lua containing a reference to lua/middleclass.lua, so very minimal diff. Also both repos were last updated 2 years ago, probably unmaintained. The only dependency on middleclass is animation-nvim and window-nvim.

I propose to replace middleclass with the fork, what do you think?
