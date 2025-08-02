From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] asio: 1.24.0 -> 1.36.0
Date: Sat, 02 Aug 2025 15:13:47 +0000
Message-ID: <414478.rc2249277398@nixpkgs.nixlore.dev>
In-Reply-To: <414478.rc2249265941@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev> <414478.rc2249265941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478#discussion_r2249277398
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asio/package.nix b/pkgs/by-name/as/asio/package.nix
> @@ -1,29 +1,50 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/asio/asio-${version}.tar.bz2";
> -    hash = "sha256-iXaBLCShGGAPb88HGiBgZjCmmv5MCr7jsN6lKOaCxYU=";
> +  src = fetchFromGitHub {
> +    owner = "chriskohlhoff";
> +    repo = "asio";
> +    tag = "asio-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";

fyi `lib.replaceStrings` is an alias for `builtins.replaceStrings` for better compatibility
