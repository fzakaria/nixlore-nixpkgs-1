From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.fzf-lua: add tests
Date: Sun, 16 Feb 2025 15:11:51 +0000
Message-ID: <382459.rc1957348897@nixpkgs.nixlore.dev>
In-Reply-To: <382459.rc1957336542@nixpkgs.nixlore.dev>
References: <382459@nixpkgs.nixlore.dev> <382459.rc1957336542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382459#discussion_r1957348897
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -160,6 +156,32 @@ in
> [...]
> +    checkPhase = ''
> +      runHook preCheck
> +      export HOME=$(mktemp -d)
> +
> +      # Linking the dependencies since makefile wants to clone them each time
> +      # for `make deps`
> +      mkdir -p deps
> +      ln -s ${vimPlugins.mini-nvim} deps/mini.nvim

I did that originally, but then changed to copy what upstream does in their `make deps` https://github.com/ibhagwan/fzf-lua/blob/0a3b70feb05879a8001c51f7a2a42fa52a9e552c/scripts/minimal_init.lua to match their behavior. they also test mini icons https://github.com/ibhagwan/fzf-lua/blob/0a3b70feb05879a8001c51f7a2a42fa52a9e552c/tests/minicons_spec.lua
