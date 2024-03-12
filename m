From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Tue, 12 Mar 2024 13:41:32 +0000
Message-ID: <286134.rc1521488044@nixpkgs.nixlore.dev>
In-Reply-To: <286134.rc1521357417@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.rc1521357417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1521488044
X-GitHub-Login: corngood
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

I still think it would be a good idea to use source-built packages as much as possible.  It should allow us to eventually make the dotnet ecosystem more nix-friendly.  For example, dropping the elf patching stuff for system libs.  We could also add support for locating sdks, runtimes, and nuget packages from multiple locations in /nix/store.

I do share your concern about the out of date release though.  There's also a question over cross-compilation, because the source built SDKs only have packages for the target platform, and I haven't been able to build them in cross yet.
