From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: Add darwin as supported platforms
Date: Thu, 02 Nov 2023 13:50:23 +0000
Message-ID: <264691.rc1380177014@nixpkgs.nixlore.dev>
In-Reply-To: <264691.rc1379610081@nixpkgs.nixlore.dev>
References: <264691@nixpkgs.nixlore.dev> <264691.rc1379610081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264691#discussion_r1380177014
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -76,7 +76,7 @@ buildDotnetModule rec {
>      description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
>      homepage = "https://github.com/JustArchiNET/ArchiSteamFarm";
>      license = licenses.asl20;
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = platforms.unix;

> I don't think Unix is correct here, we should take meta.platform from dotnet.

With my understanding, https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/compilers/dotnet/default.nix shows that dotnet supports 
```
  runtimeIdentifierMap = {
    "x86_64-linux" = "linux-x64";
    "aarch64-linux" = "linux-arm64";
    "x86_64-darwin" = "osx-x64";
    "aarch64-darwin" = "osx-arm64";
    "x86_64-windows" = "win-x64";
    "i686-windows" = "win-x86";
  };
```


With my understanding, dotnet supports unix and windows(i686+x86_64). However, I haven't tested it on Windows. I'm not sure if I should add windows to ArchiSteamFarm's supported platforms
