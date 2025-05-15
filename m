From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 15 May 2025 16:00:31 +0000
Message-ID: <405282.rc2091524133@nixpkgs.nixlore.dev>
In-Reply-To: <405282.rc2087435276@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev> <405282.rc2087435276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#discussion_r2091524133
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -70,6 +70,11 @@ let
>        // {
>          inherit callPackage fetchNupkg buildDotnetSdk;
>  
> +        generateBuildDotnetInputScript = writeScript "generate-build-dotnet-input.sh" (

> > I'm sorry for doing bikeshedding
> 
> I think naming is important, so I wouldn't consider this bikeshedding when the focus of the PR this exact thing.
> 
> IMO the name is still a bit confusing, because there's no verb.  It's meant to be used with `buildDotnetSdk`, so my instinct would have been to call it `generateDotnetSdk` (or `generate-dotnet-sdk`).  Maybe 'prefetch' would also be a good verb?  Neither are used in a ton of places from what I can tell.  There are also similar tools called '2nix' or '-to-nix'.

Maybe `generate-nix-dotnet-sdk`?

> Also, as a tangent, I always struggle with naming conventions in nix, e.g. `generateDotnetSdk` vs. `generate-dotnet-sdk`.

I usually see camelCase in nix functions and helpers and snake-case in package names, so that's the convention I've been following mentally.
