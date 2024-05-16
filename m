From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Thu, 16 May 2024 07:49:46 +0000
Message-ID: <311770.rc1602791667@nixpkgs.nixlore.dev>
In-Reply-To: <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev> <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#discussion_r1602791667
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -29,8 +24,15 @@ tcl.mkTclDerivation rec {
> [...]
> +    ./fix-darwin-bsd-clang16.patch
> +  ] ++ lib.optionals (!stdenv.isFreeBSD) [
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/buildroot/buildroot/c05e6aa361a4049eabd8b21eb64a34899ef83fc7/package/expect/0001-enable-cross-compilation.patch";
> +      hash = "sha256-yyzE0Jjac5qaj7Svn4VpMiAqSNLYrw7VZbtFqgMVncs=";
> +    })
>    ] ++ lib.optionals (stdenv.isFreeBSD) [
> +    # a nightmare, truly. context: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2113440745

Links rot.  There should be at least some explanation inline.
