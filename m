From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Fri, 17 May 2024 17:38:21 +0000
Message-ID: <311770.rc1605360247@nixpkgs.nixlore.dev>
In-Reply-To: <311770.rc1602793137@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev> <311770.rc1602793137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#discussion_r1605360247
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -28,13 +24,25 @@ tcl.mkTclDerivation rec {
> [...]
> -    ./fix-darwin-clang16.patch
> +    # Include `termios.h` on FreeBSD for `openpty`
> +    ./fix-darwin-bsd-clang16.patch
> +  ] ++ lib.optionals (!stdenv.isFreeBSD) [
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/buildroot/buildroot/c05e6aa361a4049eabd8b21eb64a34899ef83fc7/package/expect/0001-enable-cross-compilation.patch";
> +      hash = "sha256-yyzE0Jjac5qaj7Svn4VpMiAqSNLYrw7VZbtFqgMVncs=";
> +    })

I doubt this is tenable - the patch hardcodes some linux defaults. It can probably be replaced by moving those defaults into the nix code, but we would need separate defaults for each target system we're cross compiling for.
