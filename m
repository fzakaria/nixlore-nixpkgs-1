From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Sat, 14 Dec 2024 23:52:56 +0000
Message-ID: <364325.rc1885429177@nixpkgs.nixlore.dev>
In-Reply-To: <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1885429177
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -1,33 +1,46 @@
> [...]
> -  nugetDeps = ./nuget-deps.nix;
> +  nugetDeps = ./deps.nix;
>  
>    dotnetInstallFlags = [
>      "-p:PublishSingleFile=false"
>    ];
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;

Even though currently .NET 8 is the default sdk, I think we should be explicit and keep `dotnet-sdk` and `dotnet-runtime` attrs (we can drop the extra dotnet flag that forces a TargetFramework). It could be useful for example when .NET 8 will become EOL and .NET 10 will be the default: instead of automatically upgrading to incompatible 10, this package would still work but will be marked insecure.
