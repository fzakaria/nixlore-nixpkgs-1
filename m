From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: added shell completion scripts
Date: Fri, 29 Mar 2024 16:20:13 +0000
Message-ID: <289753.rc1544665548@nixpkgs.nixlore.dev>
In-Reply-To: <289753.rc1542270416@nixpkgs.nixlore.dev>
References: <289753@nixpkgs.nixlore.dev> <289753.rc1542270416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289753#discussion_r1544665548
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -82,6 +84,11 @@ mkCommon type rec {
>      mv $out/ThirdPartyNotices.txt $out/share/doc/$pname/$version/
>  
>      ln -s $out/dotnet $out/bin/dotnet
> +    # completions snippets taken from https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete

I moved installShellFiles call to common.nix and tested that completions still works for dotnet_sdk package, as well as dotnetCorePackages.dotnet_8.sdk (which looks like the source-built package you've mentioned) .
