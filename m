From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Mon, 01 Jan 2024 00:41:31 +0000
Message-ID: <277966.rc1438944274@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1438943432@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1438943432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1438944274
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "7.3.1";
> +
> +  src = fetchzip {
> +      url = "http://downloads.sf.net/sourceforge/dc3dd/dc3dd-${finalAttrs.version}.zip";
> +      hash = "sha256-SYDoqGlsROHX1a0jJX11F+yp6CeFK+tZbYOOnScC6Ig=";
> +  };
> +
> +  postPatch = ''

I see some packages use `postPatch` and [other ones](https://github.com/NixOS/nixpkgs/blob/6189bca1cc94e7a8be39eb611b942910355d9555/pkgs/development/compilers/openjdk/17.nix#L77) use `preConfigure`. So, I guess `postPatch` should be practically used for changing code content of source files and `preConfigure` to execute bash commands on source files?
