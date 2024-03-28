From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 22:06:19 +0000
Message-ID: <287609.rc1543781066@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543087309@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543087309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543781066
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +          libc = Libsystem;
> +
> +          inherit lib;
> +
> +          coreutils = bintools.coreutils_bin;
> +          gnugrep = bintools.gnugrep_bin;
> +
> +          inherit (bintools) bintools;

It shouldn’t refer to the original wrapper. `bintools.bintools` is the unwrapped bintools. `bintools.coreutils_bin` and `bintools.gnugrep_bin` are the coreutils and gnugrep packages that were passed into the previous, wrapped bintools. I have to rewrap because I can’t use `override` to replace the libc.
