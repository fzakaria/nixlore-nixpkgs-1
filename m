From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Thu, 30 Jan 2025 07:27:57 +0000
Message-ID: <377421.rc1935131990@nixpkgs.nixlore.dev>
In-Reply-To: <377421.patch.d8fbfa958a28@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev> <377421.patch.d8fbfa958a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#discussion_r1935131990
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "xwax";
> +  version = "1.9";
> +
> +  src = fetchurl {
> +    url = "https://xwax.org/releases/xwax-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-m+2PoUMYKBhlA2H0kld1W/iR8UMWEGaqp7yoxszp9jI=";
> +  };
> +

```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace-fail sdl-config "${lib.getExe' (lib.getDev SDL) "sdl-config"}"
  '';
```
When cross-compiling sdl-config will not be available in $PATH, so we must provide the full path.
