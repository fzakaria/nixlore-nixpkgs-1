From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NeoVim: LazyVim plugin in :checkhealth, but not loaded
Date: Mon, 03 Jun 2024 19:08:59 +0000
Message-ID: <316733.c2145929710@nixpkgs.nixlore.dev>
In-Reply-To: <316733@nixpkgs.nixlore.dev>
References: <316733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316733#issuecomment-2145929710
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response!

I tried your config, but get the error:

```
Error detected while processing /nix/store/rkqi9dk5cp6xkfg33qjxkl8fg1vqk243-init.vim:
line   18:
E5108: Error executing lua [string ":lua"]:1: module 'config.lazy' not found:
        no field package.preload['config.lazy']
        no file '/nix/store/y9zj7vmks6w8p4xd6dm6p71qcm8xa7lg-luajit-2.1.1693350652-env/share/lua/5.1/config/lazy.lua'
        no file '/nix/store/y9zj7vmks6w8p4xd6dm6p71qcm8xa7lg-luajit-2.1.1693350652-env/share/lua/5.1/config/lazy/init.lua'
        no file '/nix/store/y9zj7vmks6w8p4xd6dm6p71qcm8xa7lg-luajit-2.1.1693350652-env/lib/lua/5.1/config/lazy.so'
        no file '/nix/store/y9zj7vmks6w8p4xd6dm6p71qcm8xa7lg-luajit-2.1.1693350652-env/lib/lua/5.1/config.so'
stack traceback:
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
```

I am trying to wrap my head around all this, so what am I missing?

*Edit*: After a bit more thinking, I came up with this additional line in `customRC` which loads a custom config (following https://www.lazyvim.org/installation):

```
set runtimepath^=/home/${username}/.config/nvim
```

Any other tips are much appreciated, otherwise I will close.
