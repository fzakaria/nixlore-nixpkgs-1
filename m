From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 07:11:20 +0000
Message-ID: <269551.rc1404772859@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404201784@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404201784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404772859
X-GitHub-Login: Atemu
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

[`hostPlatform` is an alias to `stdenv.hostPlatform`](https://github.com/NixOS/nixpkgs/blob/86a8472db9c125fef4da159e7d0e90dbcb739873/pkgs/top-level/aliases.nix#L1030). Same with `system`. I think ofBorg was made to not like aliases, probably for good reason.
