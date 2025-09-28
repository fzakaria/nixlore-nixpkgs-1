From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Sun, 28 Sep 2025 14:42:34 +0000
Message-ID: <326374.rc2386002975@nixpkgs.nixlore.dev>
In-Reply-To: <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r2386002975
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -28,29 +27,74 @@
> [...]
>      systemd
>      alsa-lib # needed for narrator
>      flite # needed for narrator
> -    libXxf86vm # needed only for versions <1.13
> -  ];
> -
> -  libPath = lib.makeLibraryPath ([
> +    xorg.libXxf86vm # needed only for versions <1.13

[This page](https://minecraft.fandom.com/wiki/Java_Edition_1.13) says 1.13 was released in 2018. Is it worth excluding this dependency by default to reduce the size?
