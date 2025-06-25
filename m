From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Wed, 25 Jun 2025 09:34:55 +0000
Message-ID: <418779.rc2166275926@nixpkgs.nixlore.dev>
In-Reply-To: <418779.patch.6f87f7a4e067@nixpkgs.nixlore.dev>
References: <418779@nixpkgs.nixlore.dev> <418779.patch.6f87f7a4e067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779#discussion_r2166275926
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
> @@ -109,11 +147,11 @@ buildPythonPackage rec {
> [...]
>      homepage = "http://www.pyglet.org/";
>      description = "Cross-platform windowing and multimedia library";
> -    license = licenses.bsd3;
> -    # The patch needs adjusting for non‐Linux platforms.
> -    platforms = platforms.linux;
> +    license = lib.licenses.bsd3;
> +    # The patch needs adjusting for other platforms.
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
```
