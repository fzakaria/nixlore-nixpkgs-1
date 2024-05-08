From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: init darwin at 7.5.1
Date: Wed, 08 May 2024 14:50:52 +0000
Message-ID: <286188.rc1594176952@nixpkgs.nixlore.dev>
In-Reply-To: <286188.rc1582646340@nixpkgs.nixlore.dev>
References: <286188@nixpkgs.nixlore.dev> <286188.rc1582646340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286188#discussion_r1594176952
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,6 +1,4 @@
> -{ hostPlatform, callPackage }: {
> -  signal-desktop = if hostPlatform.system == "aarch64-linux"
> -    then callPackage ./signal-desktop-aarch64.nix { }
> -    else callPackage ./signal-desktop.nix { };
> -  signal-desktop-beta = callPackage ./signal-desktop-beta.nix{ };
> +{ targetPlatform, callPackage }: {
> +  signal-desktop = callPackage ./signal-desktop-${targetPlatform.system}.nix { };

> I think a throw statement is not quite same as saying that the platform is not supported in meta.platforms semantically speaking.

You're right, although what now? Do we default to building `x86_64-linux`? Wouldn't it be better to mark anything that isn't in `meta.platforms` as broken so we can entirely skip making a derivation and save resources? 

Also, if we were to default to building for `x86_64-linux`, wouldn't it be an issue if we could build it on another platform but not run it?
