From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Tue, 07 Jan 2025 17:35:38 +0000
Message-ID: <363008.rc1905829465@nixpkgs.nixlore.dev>
In-Reply-To: <363008.rc1895131627@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev> <363008.rc1895131627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#discussion_r1905829465
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -48,7 +52,19 @@ makeScopeWithSplicing' {
> [...]
> +        sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
> +        sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
> +        sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
> +        sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
> +      }
> +      // dotnet-bin
> +    )
> +    // lib.mapAttrs' (k: v: lib.nameValuePair "${k}-bin" v) dotnet-bin

I meant more whenever a non`-bin` package is used, but any warnings or traces we add will invariably make hydra mark the build as a failure, so I don't think there's anything we can do unless documenting this in the release notes as a breaking change.
