From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Mon, 15 Apr 2024 01:18:12 +0000
Message-ID: <302442.c2054270176@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2054270176
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @mrcjkb what do you recommand as a fix ?
>
> I don't think there's a clean way to solve this nicely in nixpkgs. The reason luarocks can support different versions of the same dependency is because it has a `luarocks.loader` module that is aware of the dependency tree. To make use of that feature, lua applications have to `require("luarocks.loader")`, and the luarocks installation would have to be aware of all the nix store paths where luarocks packages are installed. Might not be an impossible task, but I have no idea if that works.
>
> Without that, if a package that neorg depends on becomes outdated, we would have to either wait for neorg to update the dependency pins, or add the required dependencies (e.g. with a `_<version>` suffix) and hope that nothing breaks.
>
> > What's the ~>  ?
>
>     * `~> 1` = `>= 1, < 2`
>
>     * `~> 1.5` = `>= 1.5, < 1.6`
>
>     * `~> 1.1.5` = `>= 1.1.5, < 1.1.6`
>
>
> (comes from ruby)
>
> @vhyrro Don't you think `~> <major>` is enough to ensure backward compatibility with semver if `major > 0`? If such a dependency were to introduce a breaking change with a minor version bump, it would be a quick fix. And once the rocks.nvim lockfile support is ready, people who don't want to upgrade could still pin dependencies.

For making rocks.nvim aware, that should just involve symlinking the nix store paths into a folder which rocks.nvim would be aware of; I think it looks wherever the default install directory for the luarocks binary is, at least if I'm reading this code correctly: https://github.com/nvim-neorocks/rocks.nvim/blob/master/lua/rocks/loader.lua
