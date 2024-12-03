From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: support structuredAttrs in inputDerivation
Date: Tue, 03 Dec 2024 17:18:18 +0000
Message-ID: <361233.rc1868117408@nixpkgs.nixlore.dev>
In-Reply-To: <361233.rc1868091019@nixpkgs.nixlore.dev>
References: <361233@nixpkgs.nixlore.dev> <361233.rc1868091019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361233#discussion_r1868117408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -613,13 +613,16 @@ extendDerivation
> [...]
>         # binaries). By writing this to $out, Nix can find and register
>         # them as runtime dependencies (since Nix greps for store paths
>         # through $out to find them)
>         args = [ "-c" ''
> -         export > $out
> +         # this works with and without structuredAttrs
> +         out="${placeholder "out"}"
> +         if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi

Oh never mind that then. I've confused `export` and `env`.
This isn't nearly as big a change, so that's great.
My suggestion is potentially still an improvement, but by a tiny margin.
I'll leave the decision to you.
