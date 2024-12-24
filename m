From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 19:41:42 +0000
Message-ID: <348390.rc1896937746@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896185420@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896185420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896937746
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

I don't know if there are examples of this in other languages, however I don't see the point in allowing platforms where the packages will not be able to run on.
If we can provide this safeguard without too much trouble I don't see why not.
