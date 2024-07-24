From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Wed, 24 Jul 2024 18:00:16 +0000
Message-ID: <328785.rc1690222297@nixpkgs.nixlore.dev>
In-Reply-To: <328785.rc1690221944@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.rc1690221944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1690222297
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
> @@ -386,6 +403,11 @@ stdenv.mkDerivation rec {
>      # legal reasons (retaining the legal notices etc)
>      # As a last resort we could unpack the docs separately and symlink them in.
>      # They're in $out/share/{doc,man}.
> +  '' + lib.optionalString stdenv.isFreeBSD ''
> +    # The binary distribution is absolutely convinced that all libraries are in /usr/local/lib
> +    # If given a path for libraries, it will append `/usr/local/lib` and break it.
> +    # Patching the ELFs with sed is dirty but it works
> +    find $out -type f | xargs sed -E -i -e "s_usr/local/lib_/////////////_g"

@bgamari Can we fix this upstream :)
