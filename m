From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Sat, 07 Sep 2024 01:56:35 +0000
Message-ID: <339953.rc1747863721@nixpkgs.nixlore.dev>
In-Reply-To: <339953.patch.6c5a9e5a438c@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.patch.6c5a9e5a438c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747863721
X-GitHub-Login: GGG-KILLER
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

Also needs to be documented (I know it already existed, but I forgot to mention this when it was added)
