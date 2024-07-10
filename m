From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: 8.0.6 -> 8.0.7
Date: Wed, 10 Jul 2024 14:01:02 +0000
Message-ID: <326100.rc1672331899@nixpkgs.nixlore.dev>
In-Reply-To: <326100.rc1672284266@nixpkgs.nixlore.dev>
References: <326100@nixpkgs.nixlore.dev> <326100.rc1672284266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326100#discussion_r1672331899
X-GitHub-Login: 999eagle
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

yup, this seems to build with 8.0.1xx as well (no idea if it still works though, there *probably* was a good reason for explicitly using 8.0.2xx here? the commit that changed it is 6ee3c71201aa)

should we revert this to `sdk_8_0` then?
