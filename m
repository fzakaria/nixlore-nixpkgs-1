From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 18 Mar 2025 13:18:43 +0000
Message-ID: <365057.rc2001030681@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2694493913@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2694493913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2001030681
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # order to support apps with 32bit sound running on x86_64 architecture.
>        ./alsa-plugin-conf-multilib.patch
>      ]
> -    ++ lib.optional (stdenv.hostPlatform.useLLVM or false)
> +    ++ lib.optional (stdenv.hostPlatform.linker == "lld")

me getting confused: why would this be the hostPlatform and not the buildPlatform's linker?
