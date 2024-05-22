From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Wed, 22 May 2024 17:09:36 +0000
Message-ID: <313005.rc1610364875@nixpkgs.nixlore.dev>
In-Reply-To: <313005.rc1608625131@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev> <313005.rc1608625131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#discussion_r1610364875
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

Structured attributes are a relatively new feature, so a lot of things in Nixpkgs don’t explicitly support them. Stdenv does, but language frameworks that wrap it like .NET and Go build infrastructure usually break in completely unexpected ways.

I can think of one example that has similar implementation:
https://github.com/NixOS/nixpkgs/blob/16b7680853d2d0c7a120c21266eff4a2660a3207/pkgs/build-support/setup-hooks/auto-patchelf.sh#L56-L66

That said, I don’t have strong opinion on any particular code style w.r.t. implementation, so having different, shorter name for locals is fine as well. I’ll try to move as much renaming as possible to separate commit.
