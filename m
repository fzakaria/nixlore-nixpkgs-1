From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-dbee: init at 2024-01-13
Date: Thu, 25 Apr 2024 13:41:03 +0000
Message-ID: <286517.rc1579494747@nixpkgs.nixlore.dev>
In-Reply-To: <286517.patch.675168690a5b@nixpkgs.nixlore.dev>
References: <286517@nixpkgs.nixlore.dev> <286517.patch.675168690a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286517#discussion_r1579494747
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1027,8 +1028,29 @@
> [...]
> +          buildInputs = [ duckdb ];
> +        };
> +      in {
> +    dependencies = [ self.nui-nvim ];
> +
> +    # nvim-dbee looks for the go binary in paths returned bu M.dir() and M.bin() defined in lua/dbee/install/init.lua
> +    postPatch = ''
> +      substituteInPlace lua/dbee/install/init.lua --replace 'return vim.fn.stdpath("data") .. "/dbee/bin"' 'return "${dbee-go}/bin"'

```suggestion
      substituteInPlace lua/dbee/install/init.lua \
        --replace-fail 'return vim.fn.stdpath("data") .. "/dbee/bin"' 'return "${dbee-go}/bin"'
```
