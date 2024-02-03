From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.03 -> 0.0.23.post1, add cuda support
Date: Sat, 03 Feb 2024 11:36:05 +0000
Message-ID: <285495.rc1477052098@nixpkgs.nixlore.dev>
In-Reply-To: <285495.patch.364661dc7b0a@nixpkgs.nixlore.dev>
References: <285495@nixpkgs.nixlore.dev> <285495.patch.364661dc7b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285495#discussion_r1477052098
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -80,6 +99,10 @@ buildPythonPackage {
>      transformers
>      timm
>      # flash-attn
> +    # Checks flash-attn version, but fails as no .git found.
> +    # Should the check here allow for missing git?
> +    # https://github.com/facebookresearch/xformers/blob/e6e66958b29be6ed6428ab0664092e1733d4bdbc/setup.py#L71
> +    git

you've added the patch to allow explicitely building without git.
So it should just show a git failure log but still succeed without this right ?
