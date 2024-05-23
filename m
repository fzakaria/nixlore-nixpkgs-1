From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luv: 1.44.2-1 -> 1.48.0-2
Date: Thu, 23 May 2024 19:27:40 +0000
Message-ID: <312959.c2127878584@nixpkgs.nixlore.dev>
In-Reply-To: <312959@nixpkgs.nixlore.dev>
References: <312959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312959#issuecomment-2127878584
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Neovim is built with [libuv, which is pinned to 1.48.0](https://github.com/NixOS/nixpkgs/blob/d836a3e678084140b951392a4e2d76f92cd97ff1/pkgs/development/libraries/libuv/default.nix#L25).

Neovim is built with both libuv and [luaPackages.libluv](https://github.com/NixOS/nixpkgs/blob/45f510f9c9a60dc148b56dacdb80c3140365497d/pkgs/by-name/ne/neovim-unwrapped/package.nix#L102). Both should be [updated](https://github.com/neovim/neovim/blob/bdd5871dc5beecfbb378231d1a901f9d91d0fd9c/cmake.deps/deps.txt#L19-L20). You can see that all those rebuilt packages are vim plugins. They are rebuilt because neovim is rebuilt.

> With this many builds, this PR should target `staging`

I targeted master because updating neovim was targeted master. It causes pretty much the same vim plugins rebuilds which are considered cheap. Anyway I can't change target branch. I think it can be done by someone who can push commit to this repo. Or if you insist I can create a new PR.
