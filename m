From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Mon, 28 Apr 2025 12:47:13 +0000
Message-ID: <401723.rc2063584440@nixpkgs.nixlore.dev>
In-Reply-To: <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2063584440
X-GitHub-Login: thevar1able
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

@awwpotato

Regarding darwin failures, could you please recommend the right substitution here? I obviously hacked it together with `/build`; I kinda expected `$sourceRoot` to give me the full path, but it is just `"source"`.
