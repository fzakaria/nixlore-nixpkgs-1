From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localai: init at 2.8.0
Date: Mon, 12 Feb 2024 22:21:04 +0000
Message-ID: <288269.rc1486859155@nixpkgs.nixlore.dev>
In-Reply-To: <288269.rc1486082127@nixpkgs.nixlore.dev>
References: <288269@nixpkgs.nixlore.dev> <288269.rc1486082127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288269#discussion_r1486859155
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localai/package.nix b/pkgs/by-name/lo/localai/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +    make prepare-sources
> +    go mod tidy -v
> +  '';
> +
> +  proxyVendor = true;
> +
> +  buildPhase = ''
> +    mkdir sources

The `buildGoModule` derivation does not call `make`, therefor we have to override `buildPhase`.

The `makeFlags` could be separated, but then the custom `buildPhase` has to respect the environment variable.

Regarding directory sources, the original `Makefile` calls `git clone`, which creates the sources directory. The patched `Makefile` calls `cp`, which does not create the leading directories.
