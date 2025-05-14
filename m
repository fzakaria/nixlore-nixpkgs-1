From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Wed, 14 May 2025 22:10:08 +0000
Message-ID: <405282.rc2089826779@nixpkgs.nixlore.dev>
In-Reply-To: <405282.patch.70619b3b2988@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev> <405282.patch.70619b3b2988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#discussion_r2089826779
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -70,6 +70,11 @@ let
>        // {
>          inherit callPackage fetchNupkg buildDotnetSdk;
>  
> +        dotnet-buildsdk-input = writeScript "dotnet-buildsdk-input.sh" (

Sorry, I didn't notice this the first time, but it should be `writeScriptBin`/`writeShellScriptBin` instead of `writeScript`.

There shouldn't be any extensions either as well, otherwise people will need to specify it when running it.
