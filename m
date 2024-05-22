From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Wed, 22 May 2024 13:11:35 +0000
Message-ID: <313005.rc1609927345@nixpkgs.nixlore.dev>
In-Reply-To: <313005.rc1608625131@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev> <313005.rc1608625131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#discussion_r1609927345
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
> @@ -1,70 +1,86 @@
> [...]
>      else
>          local -r maxCpuFlag="1"
>          local -r parallelBuildFlag="false"
>      fi
>  
> -    if [ "${selfContainedBuild-}" ]; then
> -        dotnetBuildFlags+=("-p:SelfContained=true")
> +    if [[ -n ${dotnetSelfContainedBuild-} ]]; then

> commit. FWIW renaming these variables makes them clearly dotnet-specific to avoid potential collisions with other setup hooks.

Agreed for global variables, but maybe not for locals?  I'm also not a big fan of using 'Array' as a suffix, because it's not a common convention afaict.
