From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: use the module system to eval neovim configuration
Date: Sat, 23 Nov 2024 19:48:32 +0000
Message-ID: <358552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358552
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the neovim wrapper has "many" knobs and configuring neovim is a source of frustration for many, sometimes because configuring neovim itself is hard (**cough** treesitter **cough**).
It could be nice to check the arguments with an internal module via `evalModule` like the kernel does (https://github.com/NixOS/nixpkgs/blob/975e7e7c20bee89f9cf14a0b26401cb93fe36381/pkgs/os-specific/linux/kernel/generic.nix#L205):
- provides some typesafety
- the ability to merge configurations
- have some documentation mapped to the code
- control how to merge the different configuration bits with mkBefore/mkAfter etc. The order of neovim configuration is a recurrent issue.

cc @NixOS/neovim

NB: this is different from programs.neovim which can generate only one config for the whole system.

## Technical details

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358552
