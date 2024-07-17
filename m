From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Wed, 17 Jul 2024 02:01:03 +0000
Message-ID: <314716.rc1680305802@nixpkgs.nixlore.dev>
In-Reply-To: <314716.rc1680263813@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev> <314716.rc1680263813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#discussion_r1680305802
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -32,6 +32,17 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  # Remove unnecessary reference to C++ compiler. Note that MAKE_CXX is
> +  # always set to $CXX when running confugure script. If it is not set,
> +  # a reasonable fallback is used.
> +  #
> +  # See also https://savannah.gnu.org/bugs/?63668 and make commit
> +  # ffa28f3914ff402b3915f75e4fed86ac6fb1449d.

Done.
