From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlx42: fix build with clang
Date: Tue, 14 Jan 2025 20:52:57 +0000
Message-ID: <373838.rc1915585349@nixpkgs.nixlore.dev>
In-Reply-To: <373838.patch.ddeac5d0f4bb@nixpkgs.nixlore.dev>
References: <373838@nixpkgs.nixlore.dev> <373838.patch.ddeac5d0f4bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373838#discussion_r1915585349
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlx42/package.nix b/pkgs/by-name/ml/mlx42/package.nix
> @@ -22,10 +22,14 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch =
>      ''
>        patchShebangs --build ./tools
> +
> +      # clang no longer allows using -Ofast

```suggestion
      # clang no longer allows using -Ofast
      # https://github.com/codam-coding-college/MLX42/issues/147
```
