From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 23 Dec 2024 22:56:47 +0000
Message-ID: <348390.rc1896185420@nixpkgs.nixlore.dev>
In-Reply-To: <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.patch.19f8d48cad9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896185420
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

Changing this will make so that other .NET packages support platforms that they don't.

The correct thing would be changing the .NET SDK and/or runtime to include windows.
