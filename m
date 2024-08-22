From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 17:01:15 +0000
Message-ID: <336571.rc1727508397@nixpkgs.nixlore.dev>
In-Reply-To: <336571.patch.1c379e3a5724@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev> <336571.patch.1c379e3a5724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#discussion_r1727508397
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
> @@ -9,22 +9,27 @@ dotnetCheckHook() {
> [...]
> -        local disabledTestsFilters=("${dotnetDisabledTestsArray[@]/#/FullyQualifiedName!=}")
> +        dotnetTestFiltersArray=( "${dotnetTestFiltersArray[@]}" "${dotnetDisabledTestsArray[@]/#/FullyQualifiedName!=}" )
> +    fi
> +
> +    if (( ${#dotnetTestFiltersArray[@]} > 0 )); then
>          local OLDIFS="$IFS" IFS='&'
> -        dotnetTestFlagsArray+=("--filter:${disabledTestsFilters[*]//,/%2C}")
> +        dotnetTestFlagsArray+=("--filter:${dotnetTestFiltersArray[*]//,/%2C}")

@corngood should `s/,/%2C/` happen here for all filters, or only be done for the `disabledTests`?
