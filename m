From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Tue, 21 May 2024 16:32:20 +0000
Message-ID: <313005.rc1608627836@nixpkgs.nixlore.dev>
In-Reply-To: <313005.patch.f7d8046fb83c@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev> <313005.patch.f7d8046fb83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#discussion_r1608627836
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

There's quite substantial duplicate code here.  Any way we could reduce that?
