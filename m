From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 01:48:57 +0000
Message-ID: <269551.rc1404701610@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404201784@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404201784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404701610
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,81 @@
> [...]
> +         and usually works, but isn't a particularly good long-term solution.
> +    '';
> +
> +    inherit (pkgs.stdenv) system;
> +
> +    libDir = if elem system [ "x86_64-linux" "mips64-linux" "powerpc64le-linux" ]
> +             then "lib64"
> +             else "lib";

I guess the way to access it would be through `pkgs.stdenv.hostPlatform`? `pkgs.hostPlatform` doesn't seem to be available in all cases, but hopefully that is.
