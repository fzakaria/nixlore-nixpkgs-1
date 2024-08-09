From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] qt6.wrapQtAppsHook: propagate qtwayland, qtbase; qt6.wrapQtAppsNoGuiHook: init
Date: Fri, 09 Aug 2024 14:38:46 +0000
Message-ID: <333012.rc1711589473@nixpkgs.nixlore.dev>
In-Reply-To: <333012.rc1707319488@nixpkgs.nixlore.dev>
References: <333012@nixpkgs.nixlore.dev> <333012.rc1707319488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333012#discussion_r1711589473
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
> @@ -36,4 +37,8 @@ qtModule {
>        sha256 = "sha256-1EIcMj6+yIpqXAGZB3ZbrwRkl4n1o7TVP2SC1Nu1t78=";
>      })
>    ];
> +
> +  meta = {
> +    platforms = lib.subtractLists lib.platforms.darwin lib.platforms.unix;

> Small nit, and maybe inaccurate, but this might be a good case for `badPlatforms`?

I don't understand why qtwayland is not available on Darwin in the first place, and what's wrong with adding it unconditionally...
