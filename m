From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Sat, 07 Sep 2024 02:57:07 +0000
Message-ID: <339953.rc1747879340@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747860646@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747860646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747879340
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
> @@ -4,6 +4,8 @@ tmp=$(mktemp -d)
>  trap 'chmod -R +w "$tmp" && rm -fr "$tmp"' EXIT
>  
>  HOME=$tmp/.home
> +export TMPDIR="$tmp/.tmp"

It's not really meant to be sourced in a user shell.  It's only meant to be called via nix-shell in the package-fetch-deps script.

I actually would have preferred to make it all work in one file with nix-shell shebangs, but I couldn't find a way to pass the derivation path, etc.
