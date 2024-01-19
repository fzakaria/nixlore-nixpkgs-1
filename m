From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrdtool: do not autoreconf, split outputs, add tests and metadata
Date: Fri, 19 Jan 2024 10:13:06 +0000
Message-ID: <279865.rc1458723133@nixpkgs.nixlore.dev>
In-Reply-To: <279865.rc1457324961@nixpkgs.nixlore.dev>
References: <279865@nixpkgs.nixlore.dev> <279865.rc1457324961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279865#discussion_r1458723133
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrdtool/package.nix b/pkgs/by-name/rr/rrdtool/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, cairo
> +, groff
> +, tcl
> +, darwin
> +, nixosTests
> +}:
> +
> +perl.pkgs.toPerlModule (stdenv.mkDerivation rec {

I'm not sure about that, I get the same nix store path with `rec` and with `finalAttrs`. And putting a trace for example `oldAttrs.outputs` in [toPerlModule](https://github.com/NixOS/nixpkgs/blob/49e703cde28bc7cbd3042d4709db9a21f9f84537/pkgs/top-level/perl-packages.nix#L37) yields the same result.

If you mean other people overriding this package, I'm not sure about that. (I'd still call myself a beginner in nixpkgs, sorry if I write anything stupid)
