From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 15:08:11 +0000
Message-ID: <282034.rc1463424331@nixpkgs.nixlore.dev>
In-Reply-To: <282034.rc1463326775@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.rc1463326775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1463424331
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

Well you're just pinning at build time the `host->target` compiler to be used at runtime. The "why" is clear: because otherwise they just expect the compiler magically to be "there", so you have to put some value there. "Which" value should it be? Maybe add a comment explaining the offsets/why you chose `targetPackages`. Could be a reference to the manual. Also not obvious what the old values were: did they use FHS paths or `PATH`-relative names?
