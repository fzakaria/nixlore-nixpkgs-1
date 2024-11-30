From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Sat, 30 Nov 2024 07:06:07 +0000
Message-ID: <355894.rc1864138707@nixpkgs.nixlore.dev>
In-Reply-To: <355894.rc1864032305@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.rc1864032305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1864138707
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    inherit (finalAttrs) src;
> +    nativeBuildInputs = [ zstd ];
> +    dontConfigure = true;
> +    hash = "sha256-GjSAdhR3TqyLP94YncFJ+XtTkrgItaupTUmIkkEZISA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    zstd

The upstream canonical sources are ZSTD compressed, which is not quite handled automatically the way GZIP or other compressions are in Nix. See the [other comment](https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1864138388) on this topic.
