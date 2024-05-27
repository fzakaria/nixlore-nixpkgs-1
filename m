From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Mon, 27 May 2024 15:05:56 +0000
Message-ID: <311770.rc1616168470@nixpkgs.nixlore.dev>
In-Reply-To: <311770.rc1602793137@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev> <311770.rc1602793137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#discussion_r1616168470
X-GitHub-Login: Ericson2314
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

Is moving the order of the patches intentional / part of the fix?
