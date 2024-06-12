From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Wed, 12 Jun 2024 17:11:11 +0000
Message-ID: <313005.rc1636828846@nixpkgs.nixlore.dev>
In-Reply-To: <313005.rc1608627836@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev> <313005.rc1608627836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#discussion_r1636828846
X-GitHub-Login: corngood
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

It's just the fact that these are duplicated in multiple hooks.  I'm not actually sure why all the hooks are separate.  Maybe we should combine them like e.g. `zig/setup-hooks.sh`.

Anyway, this is fine for now.
