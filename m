From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mudlet: Fix build on darwin
Date: Thu, 18 Jan 2024 08:37:56 +0000
Message-ID: <281657.rc1457098478@nixpkgs.nixlore.dev>
In-Reply-To: <281657.rc1456982068@nixpkgs.nixlore.dev>
References: <281657@nixpkgs.nixlore.dev> <281657.rc1456982068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281657#discussion_r1457098478
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/darwin-AppKit.patch b/pkgs/games/mudlet/darwin-AppKit.patch
> @@ -0,0 +1,14 @@
> +diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
> +index 5b82401..2706722 100644
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -528,6 +528,8 @@ if(APPLE)
> +     target_link_libraries(mudlet cocoa-qt-glue "-framework AppKit")

Yes, it should be visible in the patch#L7, but [the original CMakeLists.txt](https://github.com/Mudlet/Mudlet/blob/3bd76f24c81226338290e3295ff4833083b8bfd3/src/CMakeLists.txt#L566) only links with AppKit when the self-updater is enabled.
Some parts of AppKit, namely the _NSAccessibility* section is referenced a few places in the app, like https://github.com/Mudlet/Mudlet/blob/3bd76f24c81226338290e3295ff4833083b8bfd3/src/AnnouncerMac.mm.

This might be more of an upstream problem? I have not tried building it outside of nix, but it looks like an error in the original cmake files, since it will not build without the updater.
