From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Wed, 20 Mar 2024 03:33:24 +0000
Message-ID: <281371.rc1531475785@nixpkgs.nixlore.dev>
In-Reply-To: <281371.rc1531174155@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.rc1531174155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1531475785
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -245,6 +246,11 @@ rec {
>           * wrapper instead? */
>          cc = targetStdenv.cc.cc;
>  
> +        /* NOTE: We must provide coreutils explicitly so that wrapCCWith
> +         * doesn't take it from pkgs, which is pkgsHostTarget, because it
> +         * would fail to run on the buildPlatform when cross-compiling. */
> +        coreutils = targetStdenv.cc.coreutils_bin;

Mhm, good observation about avoiding roundtrip wrapping. I'm curious if it'll break anything in Nixpkgs as I've implemented it -- it looks like `pythonPackages.tensorflow`, `gnuradio3_8`, and `cudaPackages.backendStdenv` are the only users within Nixpkgs.

I had seen the issue you opened -- I agree that there needs to be a better interface, but for the very short term work I have over the next two weeks, I think it's out of scope and I'd rather focus on this aspect of it. Does that make sense?
