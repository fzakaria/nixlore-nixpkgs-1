From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Mon, 01 Jan 2024 09:27:56 +0000
Message-ID: <277966.rc1438992709@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1438943507@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1438943507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1438992709
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    if stdenv.hostPlatform.isi686 && stdenv.hostPlatform.isx86_64
> +    then
> +      ./configure --prefix=$out
> +    else
> +      ./configure --build=arm --prefix=$out

At first glances could `configurePlatforms` (if needed combined with `configureFlags`) help  to keep the arch selection simpler.
