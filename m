From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Tue, 21 May 2024 16:30:00 +0000
Message-ID: <313005.rc1608625131@nixpkgs.nixlore.dev>
In-Reply-To: <313005.patch.f7d8046fb83c@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev> <313005.patch.f7d8046fb83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#discussion_r1608625131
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

There's a lot of renaming here that I don't necessarily think is an improvement, can we remove that at least for the sake of simplifying this change?
