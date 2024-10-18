From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Fri, 18 Oct 2024 17:34:32 +0000
Message-ID: <349555.rc1806820851@nixpkgs.nixlore.dev>
In-Reply-To: <349555.patch.514b00cf0870@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev> <349555.patch.514b00cf0870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#discussion_r1806820851
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -81,13 +81,17 @@ let
> [...]
> +      if lib.versionOlder release_version "13" && !stdenv.hostPlatform.isDarwin then ''
> +        sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' \
> +               -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' \
> +               lib/Driver/ToolChains/*.cpp
> +      '' else ''
> +        (cd tools && ln -s ../../clang-tools-extra extra)
> +      ''
> +    ) + lib.optionalString stdenv.hostPlatform.isMusl ''

this is removed in https://github.com/NixOS/nixpkgs/pull/348568 i think.
