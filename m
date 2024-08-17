From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Sat, 17 Aug 2024 05:20:06 +0000
Message-ID: <314716.rc1720610776@nixpkgs.nixlore.dev>
In-Reply-To: <314716.rc1680365974@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev> <314716.rc1680365974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#discussion_r1720610776
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -32,6 +32,18 @@ stdenv.mkDerivation rec {
>      ./0002-remove-impure-dirs.patch
>    ];
>  
> +  # Remove unnecessary reference to C++ compiler. Note that MAKE_CXX is
> +  # always set to $CXX when running confugure script. If it is not set,
> +  # a reasonable fallback is used.

I’ve updated the PR to use autoreconfHook with a patch to configure.ac.
