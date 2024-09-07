From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Sat, 07 Sep 2024 03:07:17 +0000
Message-ID: <339953.rc1747881613@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747863721@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747863721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747881613
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
> @@ -60,7 +64,7 @@ configureNuget() {
>          done
>      fi
>  
> -    if [[ -f paket.dependencies ]]; then
> +    if [[ -z ${keepNugetConfig-} && -f paket.dependencies ]]; then

It doesn't really fit in the `buildDotnetModule` docs, because you shouldn't have to worry about it there, but i do think there could be a whole section about the nuget package and dotnet-sdk hooks, and the variables they use: `linkNugetPackages`, etc.
