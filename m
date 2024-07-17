From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Wed, 17 Jul 2024 04:15:46 +0000
Message-ID: <314716.rc1680381210@nixpkgs.nixlore.dev>
In-Reply-To: <314716.rc1680365974@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev> <314716.rc1680365974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#discussion_r1680381210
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

If MAKE_CXX is not set (a preprocessor macro that is set to a build-time CXX value), the embedded default value for run-time CXX uses a reasonable fallback like `g++` (or `gpp` on MSDOS). I’ve updated the comment to elaborate on this behavior on more details.
