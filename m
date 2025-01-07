From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Tue, 07 Jan 2025 17:34:35 +0000
Message-ID: <363008.rc1905828334@nixpkgs.nixlore.dev>
In-Reply-To: <363008.rc1895131304@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev> <363008.rc1895131304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#discussion_r1905828334
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -69,18 +85,16 @@ makeScopeWithSplicing' {
>  
>        dotnet_8 = recurseIntoAttrs (callPackage ./8 { });
>        dotnet_9 = recurseIntoAttrs (callPackage ./9 { });
> +
> +      sdk_8_0 = dotnet_8.sdk;
> +      sdk_8_0_1xx = dotnet_8.sdk;
> +      runtime_8_0 = dotnet_8.runtime;
> +      aspnetcore_8_0 = dotnet_8.aspnetcore;

That's a great middle ground, I hadn't thought of it!
