From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faad2: 2.10.1 -> 2.11.0
Date: Tue, 14 Nov 2023 10:03:17 +0000
Message-ID: <266891.rc1392321717@nixpkgs.nixlore.dev>
In-Reply-To: <266891.rc1392306360@nixpkgs.nixlore.dev>
References: <266891@nixpkgs.nixlore.dev> <266891.rc1392306360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266891#discussion_r1392321717
X-GitHub-Login: trofi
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

In this case it's the non-static build that needs it (the inverted case). Otherwise `faad2` does not build shared library.
