From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Tue, 12 Mar 2024 18:01:07 +0000
Message-ID: <286134.rc1521909985@nixpkgs.nixlore.dev>
In-Reply-To: <286134.rc1521756556@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.rc1521756556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1521909985
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -30,21 +27,57 @@ let
> [...]
> +
> +    inherit combinePackages;
> +
> +    ## Files in versions/ are generated automatically by update.sh ##
> +    dotnet_6-bin = makeDotnet (import ./versions/6.0.nix buildAttrs);
> +    dotnet_7-bin = makeDotnet (import ./versions/7.0.nix buildAttrs);
> +    dotnet_8-bin = makeDotnet (import ./versions/8.0.nix buildAttrs);
> +    dotnet_8_0_102-bin = makeDotnet (import ./versions/8.0.102.nix buildAttrs);

I don't see why they would be different versions at all. .NET 8 SDK 8.0.201 and 8.0.102 are both part of the .NET 8.0.2 release. I think the best option would be exposing all feature bands as `dotnet_8-bin.sdk_x` (so currently `dotnet_8-bin.sdk_1` and `dotnet_8-bin.sdk_2`) and alias `dotnet_8-bin.sdk` to whatever the latest feature band currently is. We can then drop feature bands [as they become EOL](https://learn.microsoft.com/en-us/dotnet/core/porting/versioning-sdk-msbuild-vs#lifecycle) by throwing like we do with <=5.0 sdks right now.

This has the added benefit for people using nixpkgs to manage their development enviroments as .NET SDK feature bands can have major new features and bugs, see https://www.github.com/dotnet/sdk/issues/39142 which currently breaks most of the style analyzers in the `2xx` feature band while it still works in the `1xx`.
