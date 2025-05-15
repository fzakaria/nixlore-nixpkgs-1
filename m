From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 15 May 2025 16:07:35 +0000
Message-ID: <405282.rc2091537299@nixpkgs.nixlore.dev>
In-Reply-To: <405282.rc2087435276@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev> <405282.rc2087435276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#discussion_r2091537299
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -70,6 +70,11 @@ let
>        // {
>          inherit callPackage fetchNupkg buildDotnetSdk;
>  
> +        generateBuildDotnetInputScript = writeScript "generate-build-dotnet-input.sh" (

> Maybe generate-nix-dotnet-sdk?

I'm also fine with this.

> I usually see camelCase in nix functions and helpers and snake-case in package names, so that's the convention I've been following mentally.

Yeah, that's the best I've come up with too.  The package naming guidelines specifically ban camelCase and even upper case letters.  But then you have things like `autoPatchelfHook` which are technically packages...

Part of me wants to just use snake-case for everything, but camelCase is so pervasive in internal stuff (like you said functions, etc).
