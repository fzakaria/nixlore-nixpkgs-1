From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Wed, 22 May 2024 01:51:37 +0000
Message-ID: <313005.rc1609159041@nixpkgs.nixlore.dev>
In-Reply-To: <313005.rc1608625131@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev> <313005.rc1608625131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#discussion_r1609159041
X-GitHub-Login: tie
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

Sure, I’ll move variable renaming to a separate commit. FWIW renaming these variables makes them clearly dotnet-specific to avoid potential collisions with other setup hooks. But, yes, this should be in a separate change from just fixing structured attributes support.
