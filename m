From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim-dbee: build manually instead of using luarocks package
Date: Fri, 21 Feb 2025 14:23:17 +0000
Message-ID: <383940.rc1965556960@nixpkgs.nixlore.dev>
In-Reply-To: <383940.patch.70705198f662@nixpkgs.nixlore.dev>
References: <383940@nixpkgs.nixlore.dev> <383940.patch.70705198f662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383940#discussion_r1965556960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace lua/dbee/install/init.lua \
> +      --replace-fail 'return vim.fn.stdpath("data") .. "/dbee/bin"' 'return "${dbee-lib}/bin"'
> +  '';
> +
> +  preFixup = ''
> +    mkdir $target/bin
> +    ln -s ${dbee-lib}/bin/dbee $target/bin/dbee

```suggestion
    ln -s ${lib.getExe dbee-lib} $target/bin/dbee
```
