From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Tue, 05 Dec 2023 06:23:56 +0000
Message-ID: <268097.rc1414933905@nixpkgs.nixlore.dev>
In-Reply-To: <268097.rc1414895336@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev> <268097.rc1414895336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#discussion_r1414933905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15820,11 +15825,22 @@ with pkgs;
> [...]
> +    if (pkg.stdenv.cc.cc.isGNU or false && lib.versionAtLeast pkg.stdenv.cc.cc.version "13.0")
> +    then pkg.overrideAttrs(previousAttrs: previousAttrs // {
> +      env = previousAttrs.env or {} // {
> +        NIX_CFLAGS_COMPILE = (previousAttrs.env.NIX_CFLAGS_COMPILE or "") + " -w";
> +      };
> +    })
> +    else pkg;
> +

As for the (potential) point of doing checks in distros &ndash; sometimes things in distros turn out differently than upstream anticipated, be it something around dependencies, configure flags, platform, ...
