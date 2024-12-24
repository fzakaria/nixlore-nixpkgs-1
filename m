From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: add nuget.org as a package source when there is no <clear/>
Date: Tue, 24 Dec 2024 18:12:47 +0000
Message-ID: <367544.rc1896906299@nixpkgs.nixlore.dev>
In-Reply-To: <367544.patch.86b2ae1989c7@nixpkgs.nixlore.dev>
References: <367544@nixpkgs.nixlore.dev> <367544.patch.86b2ae1989c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367544#discussion_r1896906299
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
> @@ -100,6 +101,18 @@ configureNuget() {
>              -i /configuration/packageSources/__new -t attr -n value -v "$nugetSource"
>              -r /configuration/packageSources/__new -v add)
>  
> +        if [[ -n ${keepNugetConfig-} ]] && ! xmlstarlet select -t -i "/configuration/packageSources/clear" -nl "$rootConfig"; then
> +            @xmlstarlet@/bin/xmlstarlet ed --inplace \

can we use `dotnet nuget add source`  for this?
