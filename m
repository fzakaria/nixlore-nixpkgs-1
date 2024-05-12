From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: init darwin at 7.5.1
Date: Sun, 12 May 2024 19:27:46 +0000
Message-ID: <286188.rc1597696285@nixpkgs.nixlore.dev>
In-Reply-To: <286188.rc1582646340@nixpkgs.nixlore.dev>
References: <286188@nixpkgs.nixlore.dev> <286188.rc1582646340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286188#discussion_r1597696285
X-GitHub-Login: wegank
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

The cross-compiled program, in that example the compiler, still runs on the host platform (and produces executables that run on the target platform).
