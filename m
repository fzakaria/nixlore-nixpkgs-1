From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Sun, 28 Jul 2024 15:21:35 +0000
Message-ID: <327651.rc1694268370@nixpkgs.nixlore.dev>
In-Reply-To: <327651.patch.d3ca5027fabc@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.patch.d3ca5027fabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1694268370
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -5,45 +5,61 @@ dotnetCombined = with dotnetCorePackages; combinePackages [ sdk_6_0 aspnetcore_7
> [...]
> -  sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
> -  sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
> -  sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
> -} // dotnet_6_0 // dotnet_7_0 // dotnet_8_0 // dotnet_9_0
> +{ lib
> +, config
> +, recurseIntoAttrs
> +, makeSetupHook

definition `makeSetupHook` is not used
