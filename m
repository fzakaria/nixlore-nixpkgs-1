From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 03 Feb 2025 00:56:07 +0000
Message-ID: <348390.rc1938641819@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896185420@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896185420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1938641819
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -95,7 +95,7 @@ let
>  
>        platforms =
>          if args ? meta.platforms then
> -          lib.intersectLists args.meta.platforms dotnet-sdk.meta.platforms
> +          args.meta.platforms

> > If we can provide this safeguard without too much trouble I don't see why not
> 
> The problem with intersecting like this is that you are just silently dropping platforms the user provided. A better option could be using `assert`?

We could do that, but it'd break pretty much every .NET package in existence currently and a breaking change we'd need to document.

And it'd make the process of packaging more annoying because instead of `lib.platforms.linux`, one would instead need to type `[ "x64_86-linux" "aarch64-linux" ]`, which isn't a lot of work so I wouldn't consider this a blocker, just a "I'd prefer not to have to".
