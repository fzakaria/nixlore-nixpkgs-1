From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNeovimPlugin: apply luarocks -> plugin conversion to dependencies
Date: Mon, 17 Feb 2025 18:06:26 +0000
Message-ID: <303927.rc1958646365@nixpkgs.nixlore.dev>
In-Reply-To: <303927.patch.39e6d85890d5@nixpkgs.nixlore.dev>
References: <303927@nixpkgs.nixlore.dev> <303927.patch.39e6d85890d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303927#discussion_r1958646365
X-GitHub-Login: khaneliman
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

This seems we need to selectively apply ? I was trying to change out locally and it was causing luajit to fail to build.
