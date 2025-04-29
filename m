From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Tue, 29 Apr 2025 23:45:24 +0000
Message-ID: <401723.rc2067599024@nixpkgs.nixlore.dev>
In-Reply-To: <401723.rc2063584440@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.rc2063584440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2067599024
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -107,101 +80,38 @@ mkDerivation rec {
> [...]
> +
> +      sed -i 's|/usr/bin/env perl|"${perl}/bin/perl"|' contrib/openssl-cmake/CMakeLists.txt
>  
>        substituteInPlace src/Storages/System/StorageSystemLicenses.sh \
> -        --replace 'git rev-parse --show-toplevel' '$src'
> -      substituteInPlace utils/check-style/check-duplicate-includes.sh \
> -        --replace 'git rev-parse --show-toplevel' '$src'
> +        --replace-fail '$(git rev-parse --show-toplevel)' "/build/$sourceRoot"

ummmm not sure then... maybe ask on the matrix?
