From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faad2: 2.10.1 -> 2.11.0
Date: Tue, 14 Nov 2023 09:53:09 +0000
Message-ID: <266891.rc1392306360@nixpkgs.nixlore.dev>
In-Reply-To: <266891.patch.2377882c2e24@nixpkgs.nixlore.dev>
References: <266891@nixpkgs.nixlore.dev> <266891.patch.2377882c2e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266891#discussion_r1392306360
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faad2/default.nix b/pkgs/development/libraries/faad2/default.nix
> @@ -13,19 +13,42 @@
> [...]
> +  ];
>  
> -  nativeBuildInputs = [ autoreconfHook ];
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [

just curious, is this check needed? I thought [`makeStaticLibraries` set cmakeFlags](https://github.com/NixOS/nixpkgs/blob/9290bb56546e4c9b99f7960ce08943a10108d65a/pkgs/stdenv/adapters.nix#L88) for static builds
