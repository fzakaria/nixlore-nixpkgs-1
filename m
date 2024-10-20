From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ponyc: 0.54.0 -> 0.58.6; pony-corral: 0.8.0 -> 0.8.1
Date: Sun, 20 Oct 2024 08:51:34 +0000
Message-ID: <349902.rc1807732917@nixpkgs.nixlore.dev>
In-Reply-To: <349902.patch.debd6458f7cc@nixpkgs.nixlore.dev>
References: <349902@nixpkgs.nixlore.dev> <349902.patch.debd6458f7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349902#discussion_r1807732917
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -93,18 +105,32 @@ stdenv.mkDerivation (rec {
> [...]
> +    "-Wno-error=redundant-move"
> +    "-Wno-error=implicit-fallthrough"
> +  ];
>  
>    # make: *** [Makefile:222: test-full-programs-release] Killed: 9
>    doCheck = !stdenv.hostPlatform.isDarwin;
>  
> -  installPhase = "make config=release prefix=$out "

This was questionable even with nixfmt, so redid it.
