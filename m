From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 14:00:36 +0000
Message-ID: <282034.rc1463326775@nixpkgs.nixlore.dev>
In-Reply-To: <282034.patch.67646d04331e@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.patch.67646d04331e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1463326775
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

The comment is a bit misleading, it's not the one used for the actual "build"
