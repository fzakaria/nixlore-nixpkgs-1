From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNeovimPlugin: apply luarocks -> plugin conversion to dependencies
Date: Mon, 17 Feb 2025 18:20:59 +0000
Message-ID: <303927.rc1958657808@nixpkgs.nixlore.dev>
In-Reply-To: <303927.rc1958646365@nixpkgs.nixlore.dev>
References: <303927@nixpkgs.nixlore.dev> <303927.rc1958646365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303927#discussion_r1958657808
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
> @@ -19,14 +19,31 @@ in
> [...]
> +        })) (oa.nativeBuildInputs or []);
> +
> +        # TODO: This should probably be applied recursively to luarocks packages
> +        propagatedBuildInputs = map (drv: drv.overrideAttrs (oa': {
> +          inherit extraConfig;
> +          nativeBuildInputs = oa'.nativeBuildInputs or [] ++ [
> +            lua.pkgs.luarocksMoveDataFolder
> +          ];

Hmm, I guess so, since luarocks doesn't actually have official support for luajit, afaict (there's no `--lua-version jit` option, for instance).
