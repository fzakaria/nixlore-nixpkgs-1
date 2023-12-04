From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet-sdk: add more tests
Date: Mon, 04 Dec 2023 22:45:00 +0000
Message-ID: <267743.rc1414595617@nixpkgs.nixlore.dev>
In-Reply-To: <267743.patch.8e065e606ec4@nixpkgs.nixlore.dev>
References: <267743@nixpkgs.nixlore.dev> <267743.patch.8e065e606ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267743#discussion_r1414595617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/dotnet/default.nix b/pkgs/test/dotnet/default.nix
> @@ -1,5 +1,35 @@
> -{ callPackage }:
> +{ lib, callPackage, linkFarmFromDrvs, dotnetCorePackages }:
>  
> +let
> +  inherit (dotnetCorePackages) sdk_6_0 sdk_7_0 sdk_8_0;

```suggestion
  sdks = with dotnetCorePackages; [ sdk_6_0 sdk_7_0 sdk_8_0 ];
```
