From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: add nuget.org as a package source when there is no <clear/>
Date: Wed, 05 Feb 2025 13:22:57 +0000
Message-ID: <367544.rc1942938231@nixpkgs.nixlore.dev>
In-Reply-To: <367544.patch.86b2ae1989c7@nixpkgs.nixlore.dev>
References: <367544@nixpkgs.nixlore.dev> <367544.patch.86b2ae1989c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367544#discussion_r1942938231
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
> @@ -100,6 +101,10 @@ configureNuget() {
>              -i /configuration/packageSources/__new -t attr -n value -v "$nugetSource"
>              -r /configuration/packageSources/__new -v add)
>  
> +        if [[ -n ${keepNugetConfig-} ]] && ! xmlstarlet select -t -i "/configuration/packageSources/clear" -nl "$rootConfig"; then
> +            dotnet nuget add source https://api.nuget.org/v3/index.json --name nuget.org --configfile nuget.config

Will this be okay if there's already a source called "nuget.org"?
