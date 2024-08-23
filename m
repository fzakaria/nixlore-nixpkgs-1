From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 19:22:48 +0000
Message-ID: <336824.rc1729422852@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1729389556@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1729389556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729422852
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
> @@ -73,22 +71,23 @@ dotnetInstallHook() {
>                     -p:ContinuousIntegrationBuild=true \
>                     -p:Deterministic=true \
>                     -p:OverwriteReadOnlyFiles=true \
> -                   --output "$pkgs" \
> +                   --output "$out/share/nuget/source" \
>                     --configuration "$dotnetBuildType" \
> -                   --no-build \

I think I can remove this hack.  I had originally tried to build `avalonia` using `buildDotnetModule`, and it calls build tasks from publish/pack targets, which fail when this is set.

If we encounter packages like this in the future, we might need to add a flag.
