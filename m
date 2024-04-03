From: "4lxs" <4lxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.competitest-nvim: init at 2024-01-23
Date: Wed, 03 Apr 2024 04:50:09 +0000
Message-ID: <301023.rc1548908567@nixpkgs.nixlore.dev>
In-Reply-To: <301023.rc1548694670@nixpkgs.nixlore.dev>
References: <301023@nixpkgs.nixlore.dev> <301023.rc1548694670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301023#discussion_r1548908567
X-GitHub-Login: 4lxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -404,6 +404,10 @@
>      '';
>    };
>  
> +  competitest-nvim = super.competitest-nvim.overrideAttrs {
> +    dependencies = with self; [ nui-nvim ];

it is, it's just more common in overrides.nix and it's also that way in the [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs-adding-new-plugins-to-nixpkgs), so I just copied. either way, I fixed it.

I also added the `nvimRequireCheck` and (as I didn't find documentation on it) assumed `doInstallCheck` should be added with it.
