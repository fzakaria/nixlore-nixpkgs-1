From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lz4json: init at 2-unstable-2019-12-29
Date: Mon, 30 Dec 2024 09:50:45 +0000
Message-ID: <327009.rc1899423671@nixpkgs.nixlore.dev>
In-Reply-To: <327009.patch.126435079083@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev> <327009.patch.126435079083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009#discussion_r1899423671
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lz4json/package.nix b/pkgs/by-name/lz/lz4json/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [
> +    lz4
> +    pkg-config
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -D lz4jsoncat $out/bin/lz4jsoncat

I think the `installPhase` can be completely removed.

In the project's readme I see that you can update the C make flags: `make CFLAGS="-I/usr/local/include -O2" LDFLAGS="-L/usr/local/lib"`, therefore, you could just update the make flags accordingly (See examples in `nixpkgs` repo) and remove the custom `installPhase` attribute.
