From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Tue, 12 Mar 2024 13:14:18 +0000
Message-ID: <286134.rc1521444274@nixpkgs.nixlore.dev>
In-Reply-To: <286134.rc1521357417@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.rc1521357417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1521444274
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -30,21 +27,57 @@ let
> [...]
> +    dotnet_8_0_102-bin = makeDotnet (import ./versions/8.0.102.nix buildAttrs);
> +    dotnet_9-bin = makeDotnet (import ./versions/9.0.nix buildAttrs);
> +
> +    # We don't have source-builds of 6/7
> +    dotnet_6 = dotnet_6-bin;
> +    dotnet_7 = dotnet_7-bin;
> +    dotnet_8 = makeDotnet (callPackage ./8 { bootstrapSdk = dotnet_8_0_102-bin.sdk; });
> +    dotnet_9 = makeDotnet (callPackage ./9 {});

I mean, according to what omajid said:

> The LICENSE file for the linux SDK tarballs, as far as I am aware, is not the proprietary EULA.

We don't need to worry about that since we only handle mac and linux, if we handled windows then that'd be a concern.

I just downloaded every runtime, SDK and ASP.NET Core runtime tarball from MS for the latest versions of .NET 6, 7 and 8 and am reading through the licenses and I don't see any proprietary ones so far.
