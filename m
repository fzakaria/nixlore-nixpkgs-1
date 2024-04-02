From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 13:50:51 +0000
Message-ID: <295844.rc1547932299@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547889696@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547889696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1547932299
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -177,6 +177,8 @@ stdenvNoCC.mkDerivation (args // {
>      "--prefix LD_LIBRARY_PATH : ${dotnet-sdk.icu}/lib"
>    ];
>  
> +  __structuredAttrs = true;

I see, I thought we'd need to eval `$NIX_ATTRS_SH_FILE` for the vars to be available but the docs don't mention the default builders already do that for us.
