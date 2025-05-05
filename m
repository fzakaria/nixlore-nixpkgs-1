From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 20:36:59 +0000
Message-ID: <404226.rc2074152022@nixpkgs.nixlore.dev>
In-Reply-To: <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2074152022
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "nvim-neorocks";
> +    repo = "lux";
> +    # NOTE: Lux's tags represent the lux-cli version, which may differ from the lux-lua version
> +    rev = "v0.3.14";
> +    hash = "sha256-gkUj3eeN0GnHM5sN4SKM/nHeBKe9ifrkg8TZRvA7FlM=";
> +  };

Does someone have a better suggestion for this?
We would ideally want `lux-lua` and `lux-cli` to be in sync (so they use the same `lux-lib` crate versions.

Perhaps I should use set lux-cli's source to `luaPackages.lux-lua.src`, but that doesn't feel right.
Or maybe this can be solved by adding an update script (in a follow-up PR).
