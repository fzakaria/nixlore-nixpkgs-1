From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bug fix in signal desktop update script
Date: Wed, 13 Dec 2023 07:57:49 +0000
Message-ID: <273721.rc1424974854@nixpkgs.nixlore.dev>
In-Reply-To: <273721.patch.30ffaf52faba@nixpkgs.nixlore.dev>
References: <273721@nixpkgs.nixlore.dev> <273721.patch.30ffaf52faba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273721#discussion_r1424974854
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -2,5 +2,5 @@
>    signal-desktop = if hostPlatform.system == "aarch64-linux"
>      then callPackage ./signal-desktop-aarch64.nix { }
>      else callPackage ./signal-desktop.nix { };
> -  signal-desktop-beta = ./signal-desktop-beta.nix;
> +  signal-desktop-beta = callPackage ./signal-desktop-beta.nix{ };

Interesting how this even evaluated...
