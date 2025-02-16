From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.fzf-lua: add tests
Date: Sun, 16 Feb 2025 14:13:35 +0000
Message-ID: <382459.rc1957336542@nixpkgs.nixlore.dev>
In-Reply-To: <382459.patch.7f931c6d1f9a@nixpkgs.nixlore.dev>
References: <382459@nixpkgs.nixlore.dev> <382459.patch.7f931c6d1f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382459#discussion_r1957336542
X-GitHub-Login: teto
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

not sure how mini works but looks like it only uses mini-test so vimPlugins.mini-test could alleviate the closure.
