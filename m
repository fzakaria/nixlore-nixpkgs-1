From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Thu, 29 May 2025 17:05:19 +0000
Message-ID: <394294.rc2114384662@nixpkgs.nixlore.dev>
In-Reply-To: <394294.patch.9dbc689a07a7@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev> <394294.patch.9dbc689a07a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#discussion_r2114384662
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -38,6 +38,34 @@ let
> [...]
> +    "powerpc-unknown-linux-gnu"
> +    "powerpc64-unknown-linux-gnu"
> +    "s390-unknown-linux-gnu"
> +    "sparc-unknown-linux-gnu"
> +    "vax-unknown-linux-gnu"
> +    "x86_64-unknown-linux-gnu"
> +    "xscale-unknown-linux-gnu"
> +  ];

nit: `stdenv.targetPlatform.config` is the only possible duplicate and therefore can only possibly equal one of these, and IIRC `lib.unique` is slow. However it probably doesn’t matter given the tiny constant factors here.
