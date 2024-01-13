From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readstat: fix `gcc-13` build failure
Date: Sat, 13 Jan 2024 20:03:26 +0000
Message-ID: <280754.rc1451596673@nixpkgs.nixlore.dev>
In-Reply-To: <280754.rc1451592237@nixpkgs.nixlore.dev>
References: <280754@nixpkgs.nixlore.dev> <280754.rc1451592237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280754#discussion_r1451596673
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/readstat/default.nix b/pkgs/applications/science/math/readstat/default.nix
> @@ -16,8 +16,22 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  postPatch = ''
> +    # Drop blanket -Werror to fix builds fore newer toolchains, like
> +    # gcc-13.
> +    substituteInPlace Makefile.am \
> +      --replace ' -Werror ' ' '
> +  '';
> +

i flip flop on `-Werror` for package distribution (as a developer it's great). cases like this where there is a use after free seems like it did good, many others are just a waste of time.
