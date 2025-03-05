From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rott: move to pkgs/by-name tree and add shareware data
Date: Wed, 05 Mar 2025 18:45:14 +0000
Message-ID: <386473.rc1981979449@nixpkgs.nixlore.dev>
In-Reply-To: <386473.patch.c0f8e318d77c@nixpkgs.nixlore.dev>
References: <386473@nixpkgs.nixlore.dev> <386473.patch.c0f8e318d77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386473#discussion_r1981979449
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  makeFlags = [
> +    "SHAREWARE=${if buildShareware then "1" else "0"}"
> +    # when using SDL_compat instead of SDL1, SDL_mixer isn't correctly detected,
> +    # but there is no harm just specifying it

Let's wait for #387357 to get rid of this
