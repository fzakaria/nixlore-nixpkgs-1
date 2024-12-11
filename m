From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 23:34:02 +0000
Message-ID: <364360.rc1881159466@nixpkgs.nixlore.dev>
In-Reply-To: <364360.r2497250171@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.r2497250171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881159466
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3755,6 +3755,10 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> +  hellwal = callPackage ./../by-name/he/hellwal/package.nix {
> +    stdenv = gccStdenv;

Does it not work with clang on Darwin? Also, this is not necessary - just directly use gccStdenv within the derivation
