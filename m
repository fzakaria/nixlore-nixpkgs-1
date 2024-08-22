From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 17:10:27 +0000
Message-ID: <336571.rc1727522399@nixpkgs.nixlore.dev>
In-Reply-To: <336571.rc1727508397@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev> <336571.rc1727508397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#discussion_r1727522399
X-GitHub-Login: corngood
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

Actually maybe it should be only for `disabledTests`, since those are test names, and `testFilters` is filter expressions, which should be escaped properly.
