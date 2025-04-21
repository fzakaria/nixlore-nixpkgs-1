From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kraken2: init at 2.1.5
Date: Mon, 21 Apr 2025 07:45:52 +0000
Message-ID: <400460.rc2052088993@nixpkgs.nixlore.dev>
In-Reply-To: <400460.r2780746207@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev> <400460.r2780746207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460#discussion_r2052088993
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    perl
> +    wget
> +    gnused
> +    findutils
> +    libgcc
> +    llvmPackages.openmp
> +    zlib
> +  ];

`buildInputs` is for libraries to link against or source from (if it's an interpreted program), for stuff that is supposed to get executed use `nativeBuildInputs` (also `gnused`, `findutils` and `libgcc` are already parts of `stdenv`, adding them here is redundant)
