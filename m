From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Disables azure telemetry to fix installing packages due to non-ascii distro name
Date: Tue, 04 Jun 2024 04:01:01 +0000
Message-ID: <317051.rc1625309698@nixpkgs.nixlore.dev>
In-Reply-To: <317051.rc1625305919@nixpkgs.nixlore.dev>
References: <317051@nixpkgs.nixlore.dev> <317051.rc1625305919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317051#discussion_r1625309698
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -103,6 +103,7 @@ mkCommon type rec {
>      mv $out/ThirdPartyNotices.txt $out/share/doc/$pname/$version/
>  
>      ln -s $out/dotnet $out/bin/dotnet
> +    wrapProgram "$out/bin/dotnet" --set AZURE_TELEMTRY_DISABLE 1

I swear i built this and it worked...
Maybe i had the environment variable set from another shell?
