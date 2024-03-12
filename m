From: "omajid" <omajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Tue, 12 Mar 2024 14:11:39 +0000
Message-ID: <286134.rc1521542657@nixpkgs.nixlore.dev>
In-Reply-To: <286134.rc1521357417@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.rc1521357417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1521542657
X-GitHub-Login: omajid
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

In case it's not obvious (it wasn't to me at first), please note that 8.0.1xx and 8.0.2xx are both maintained in parallel. Both are getting bugfixes.

In fact, 8.0.1xx will be maintained for the entire duration of .NET 8's lifecycle, while 8.0.2xx will be EOL'ed by upstream when the associated Visual Studio version goes EOL. There would be a 8.0.3xx (and possibly 8.0.4xx, and so on) to replace it, though.
