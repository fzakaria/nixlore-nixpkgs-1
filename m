From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] update lua package set + several small fixes
Date: Tue, 30 Apr 2024 22:26:04 +0000
Message-ID: <305799.c2087586750@nixpkgs.nixlore.dev>
In-Reply-To: <305799@nixpkgs.nixlore.dev>
References: <305799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305799#issuecomment-2087586750
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the full nixpkgs review was too much so I've limited my testing to:
- built neovim and knot-resolver
- run lua-tests
- nixpkgs-review on vimPlugins and luaPackages
- build my config with it

Bottom line is the resty packages are broken (because they need the submodules I think) but:
- some of them are already broken
- they have no maintainer
- I am not sure yet how to decide how to tell `luarocks-nix` to generate the src with the submodules (short term a whitelist probably, later a smart mode for submodule autodetection in nurl ?).

The latter issues can be solved easily during ZHF. I would like to get this into staging-next first because it will unblock some fixes for neovim plugin dependencies, which I would like to have in the 24.05 release.
