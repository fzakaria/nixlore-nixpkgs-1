From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 13:36:36 +0000
Message-ID: <295844.rc1547901464@nixpkgs.nixlore.dev>
In-Reply-To: <295844.rc1547889696@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev> <295844.rc1547889696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#discussion_r1547901464
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -177,6 +177,8 @@ stdenvNoCC.mkDerivation (args // {
>      "--prefix LD_LIBRARY_PATH : ${dotnet-sdk.icu}/lib"
>    ];
>  
> +  __structuredAttrs = true;

It pretty much has to be done this way for bash to recognise this as an array.
