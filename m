From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Sat, 09 Mar 2024 06:28:56 +0000
Message-ID: <286134.rc1518490054@nixpkgs.nixlore.dev>
In-Reply-To: <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1518490054
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -30,16 +29,24 @@ let
> [...]
> -  sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
> -  sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 6.0 (LTS) or 7.0 (Current)";
> -} // dotnet_6_0 // dotnet_7_0 // dotnet_8_0
> +
> +  self = {
> +    inherit systemToDotnetRid;
> +
> +    combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) {};

I believe something we can do here is `withExtraSdks` and then imply the dotnet that this is part of as the CLI (first arg).

e.g.: `dotnetPackages_9.withExtraSdks [dotnetPackages_8.sdk]` would be the same as `dotnetPackages_9.combinePackages [dotnetPackages_9.sdk dotnetPackages_8.sdk]`.
