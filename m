From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.fzf-lua: add tests
Date: Sun, 16 Feb 2025 18:26:35 +0000
Message-ID: <382459.rc1957385529@nixpkgs.nixlore.dev>
In-Reply-To: <382459.patch.7f931c6d1f9a@nixpkgs.nixlore.dev>
References: <382459@nixpkgs.nixlore.dev> <382459.patch.7f931c6d1f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382459#discussion_r1957385529
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -160,6 +157,48 @@ in
> [...]
> +      ln -s ${vimPlugins.nvim-web-devicons} deps/nvim-web-devicons
> +
> +      # TODO: remove with new nvim-web-devicons release
> +      # Disabled devicons test because we have old version as dep and fzf-lua checks for a new icon
> +      substituteInPlace tests/file/ui_spec.lua \
> +      --replace-fail \
> +        "T[\"files()\"][\"icons\"] = new_set({ parametrize = { { \"devicons\" }, { \"mini\" } } })" \
> +        "T[\"files()\"][\"icons\"] = new_set({ parametrize = { { \"mini\" } } })"

```suggestion
        --replace-fail \
          "T[\"files()\"][\"icons\"] = new_set({ parametrize = { { \"devicons\" }, { \"mini\" } } })" \
          "T[\"files()\"][\"icons\"] = new_set({ parametrize = { { \"mini\" } } })"
```
