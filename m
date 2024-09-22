From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlx42: format and clean up
Date: Sun, 22 Sep 2024 08:59:53 +0000
Message-ID: <343492.rc1770265363@nixpkgs.nixlore.dev>
In-Reply-To: <343492.patch.4140c524d638@nixpkgs.nixlore.dev>
References: <343492@nixpkgs.nixlore.dev> <343492.patch.4140c524d638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343492#discussion_r1770265363
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlx42/package.nix b/pkgs/by-name/ml/mlx42/package.nix
> @@ -15,32 +16,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postInstall = ''
>      mkdir -p $out/lib/pkgconfig
>      substituteAll ${./mlx42.pc} $out/lib/pkgconfig/mlx42.pc
>    '';
>  
>    meta = {
> -    changelog = "https://github.com/codam-coding-college/MLX42/releases/tag/${finalAttrs.src.rev}";
> +    changelog = "https://github.com/codam-coding-college/MLX42/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/codam-coding-college/MLX42/releases/tag/v${finalAttrs.version}";
```

version doesn't have `v` prefix
