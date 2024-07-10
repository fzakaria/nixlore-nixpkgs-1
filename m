From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: 8.0.6 -> 8.0.7
Date: Wed, 10 Jul 2024 14:11:09 +0000
Message-ID: <326100.rc1672354742@nixpkgs.nixlore.dev>
In-Reply-To: <326100.rc1672284266@nixpkgs.nixlore.dev>
References: <326100@nixpkgs.nixlore.dev> <326100.rc1672284266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326100#discussion_r1672354742
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -20,8 +27,8 @@ buildDotnetModule rec {
>        --replace TargetFrameworks TargetFramework \
>    '';
>  
> -  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0_2xx ];
> -  dotnet-runtime = dotnetCorePackages.sdk_8_0_2xx;
> +  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0_3xx ];

it was pinned to 2xx because it didn't build on 3xx.  maybe the same thing your patch fixes?

I guess we should either put it back to 8_0, with the patch, and hope that it continues to build on the latest sdk, or pin it to 1xx and drop the patch.  I don't really have a strong opinion on that.
