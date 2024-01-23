From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 18:04:12 +0000
Message-ID: <282034.rc1463729732@nixpkgs.nixlore.dev>
In-Reply-To: <282034.rc1463326775@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.rc1463326775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1463729732
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
> @@ -46,6 +52,26 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
> +  postFixup = ''
> +    # The build info (parameters to ./configure) are hardcoded
> +    # into the library. This clears all references to $dev/include.
> +    remove-references-to -t $dev $(readlink -f $out/lib/libpmix.so)
> +
> +    # Fix compiler to the one pmix was built with

> The fact that you use targetPackages instead of just stdenv.cc is supposed to make it cross compiler proof

I think this comment would be more helpful checked in git, than the current comment is. E.g. just briefly mention that `stdenv.cc` is `build->host`, but at runtime we need `host->target`, so we take `targetPackages.stdenv.cc`
