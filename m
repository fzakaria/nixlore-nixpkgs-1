From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: allow fetching nuget dependencies at compile time
Date: Wed, 12 Jun 2024 04:03:32 +0000
Message-ID: <314990.rc1635783557@nixpkgs.nixlore.dev>
In-Reply-To: <314990.patch.5a573fbe06ca@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev> <314990.patch.5a573fbe06ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990#discussion_r1635783557
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -43,7 +54,7 @@ EOF
>      find -name paket.dependencies -exec sed -i 's+source .*+source @nugetSource@/lib+g' {} \;
>      find -name paket.lock -exec sed -i 's+remote:.*+remote: @nugetSource@/lib+g' {} \;
>  
> -    dotnet tool restore --add-source "@nugetSource@/lib"
> +    #dotnet tool restore --add-source "@nugetSource@/lib"

Commented out due to making a network call; I believe that telemetry will just need to be disabled with `export DOTNET_CLI_TELEMETRY_OPTOUT=1` now that I think about it.
