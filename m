From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Thu, 13 Jun 2024 10:13:02 +0000
Message-ID: <319325.c2165219046@nixpkgs.nixlore.dev>
In-Reply-To: <319325@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#issuecomment-2165219046
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I made an innacurate comment earlier but, it is actually possible to add jsregexp manually to neovim via the extraLuaPackages option of the makeNeovimConfig function.

However, from what I gather, this is for doing it automatically when plugins declare propagated build inputs so that things like jsregexp will be added automatically? If so thats cool and good for user experience.

Also, the extraLuaPackages option is not exposed by the programs.neovim module so it is possible that people dont know about this.

I actually didnt even know luasnip needed jsregexp but I added it to [the example config of nixCats](https://github.com/BirdeeHub/nixCats-nvim/blob/7ff8e28d53ca86f608c38836515534e45d9e1510/flake.nix#L267-L273) just now which uses makeNeovimConfig internally for that part of it.

This issue aside, maybe this option should be exposed in the module options for programs.neovim? Maybe withPython3Packages should be exposed as well? They can be passed directly into pkgs.wrapNeovim so the module doesnt even need to change in structure, just have it added.
