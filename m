From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Disables azure telemetry to fix installing packages due to non-ascii distro name
Date: Tue, 04 Jun 2024 04:50:39 +0000
Message-ID: <317051.rc1625340313@nixpkgs.nixlore.dev>
In-Reply-To: <317051.rc1625305919@nixpkgs.nixlore.dev>
References: <317051@nixpkgs.nixlore.dev> <317051.rc1625305919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317051#discussion_r1625340313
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

I fixed the typo, but I can't seem to replicate the original issue anymore with dotnet from nixpkgs, or even the nixpkgs versions that I was having issues with earlier, which probably means the issue still wasn't fixed, but there's some impurity in my system causing this to happen. I tried clearing all the dotnet caches I could find though.
 If someone else having issues could make sure this fixes the problem, that would be great. Otherwise I would recommend still merging this regardless.
