From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: only build on x86_64-linux
Date: Wed, 08 May 2024 11:38:15 +0000
Message-ID: <310053.rc1593887795@nixpkgs.nixlore.dev>
In-Reply-To: <310053.rc1593779010@nixpkgs.nixlore.dev>
References: <310053@nixpkgs.nixlore.dev> <310053.rc1593779010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310053#discussion_r1593887795
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -2,5 +2,7 @@
>    signal-desktop = if hostPlatform.system == "aarch64-linux"
>      then callPackage ./signal-desktop-aarch64.nix { }
>      else callPackage ./signal-desktop.nix { };
> -  signal-desktop-beta = callPackage ./signal-desktop-beta.nix{ };
> +  signal-desktop-beta = if hostPlatform.system == "x86_64-linux"
> +    then callPackage ./signal-desktop-beta.nix { }
> +    else { };

Good idea. Implemented.
