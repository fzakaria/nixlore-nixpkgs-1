From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib25519: init at 20240321
Date: Mon, 15 Jul 2024 15:24:07 +0000
Message-ID: <319618.rc1678010431@nixpkgs.nixlore.dev>
In-Reply-To: <319618.patch.76653abe47ea@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev> <319618.patch.76653abe47ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618#discussion_r1678010431
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  # autoconfig --build --host etc. arguments: disable
> +  configurePlatforms = [ ];
> +  # Pass the hostPlatform string
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure --host=${system} --prefix=$out
> +    runHook postConfigure
> +  '';

I guess you will either set `configurePlatforms = [ ]` or override `configurePhase`, but not both?
