From: "danielalvsaaker" <danielalvsaaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Disables azure telemetry to fix installing packages due to non-ascii distro name
Date: Tue, 04 Jun 2024 03:53:39 +0000
Message-ID: <317051.rc1625305919@nixpkgs.nixlore.dev>
In-Reply-To: <317051.patch.92ead676eeb0@nixpkgs.nixlore.dev>
References: <317051@nixpkgs.nixlore.dev> <317051.patch.92ead676eeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317051#discussion_r1625305919
X-GitHub-Login: danielalvsaaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -103,6 +103,7 @@ mkCommon type rec {
>      mv $out/ThirdPartyNotices.txt $out/share/doc/$pname/$version/
>  
>      ln -s $out/dotnet $out/bin/dotnet
> +    wrapProgram "$out/bin/dotnet" --set AZURE_TELEMTRY_DISABLE 1

Typo: TELEMTRY should be TELEMETRY
