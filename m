From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 01:22:38 +0000
Message-ID: <348390.rc1896262261@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896185420@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896185420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896262261
X-GitHub-Login: js6pak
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

Actually the first issue with this code is that it should take the `meta.platforms` of the `dotnet-runtime` not `dotnet-sdk` right? (@corngood)

Also this is an artifact of when this PR was using self-contained, with which you can make a derivation for platforms that nixpkgs doesn't have a runtime package for (because it can download the runtime from nuget).
