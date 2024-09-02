From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] nixos/fontconfig: hack to put everyone's fonts back
Date: Mon, 02 Sep 2024 00:22:09 +0000
Message-ID: <338326.rc1740223997@nixpkgs.nixlore.dev>
In-Reply-To: <338326.patch.49d33d4a6b15@nixpkgs.nixlore.dev>
References: <338326@nixpkgs.nixlore.dev> <338326.patch.49d33d4a6b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338326#discussion_r1740223997
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -180,8 +180,14 @@ let
> [...]
> -    ln -s ${pkg.out}/etc/fonts/fonts.conf \
> +    cp ${pkg.out}/etc/fonts/fonts.conf \
>            $dst/../fonts.conf
> +
> +    # horrible sed hack to add the line that was accidentally removed
> +    # from the default config in #324516
> +    # FIXME: fix that, revert this
> +    sed "5i <include ignore_missing="yes">/etc/fonts/conf.d</include>" -i $dst/../fonts.conf

need to escape the quotes
