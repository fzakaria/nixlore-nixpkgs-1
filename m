From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Wed, 22 May 2024 01:33:15 +0000
Message-ID: <313005.rc1609148953@nixpkgs.nixlore.dev>
In-Reply-To: <313005.rc1608627836@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev> <313005.rc1608627836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#discussion_r1609148953
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
> @@ -1,70 +1,86 @@
> [...]
>  dotnetInstallHook() {
>      echo "Executing dotnetInstallHook"
>  
>      runHook preInstall
>  
> -    if [ "${selfContainedBuild-}" ]; then
> -        dotnetInstallFlags+=("--self-contained")
> +    local -r hostRuntimeId=@runtimeId@

Are you referring to `$__structuredAttrs` branches? We can probably check for `[[ -z $__structuredAttrs ]]` instead and avoid using `*Array` variables, but then we’d still have to re-declare arrays as local since we are appending to them in some cases, so ~similar LoC count. I don’t think there is much we can do here.
