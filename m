From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _86Box: darwin support, add maintainer, derivation cleanup (`with lib;` and RFC format)
Date: Sat, 17 Aug 2024 14:43:16 +0000
Message-ID: <335384.rc1720786654@nixpkgs.nixlore.dev>
In-Reply-To: <335384.rc1720785828@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev> <335384.rc1720785828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384#discussion_r1720786654
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/darwin.patch b/pkgs/applications/emulators/86box/darwin.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -673,6 +673,10 @@ plat_init_rom_paths(void)
> +         rom_add_path(QDir(path).filePath("86Box/roms").toUtf8().constData());
> + #endif
> +     }
> ++
> ++    #ifdef __APPLE__
> ++    rom_add_path("@out@/share/86Box/roms/");
> ++    #endif

@jchv Are ROMs picked up automatically on Linux? I didn't test it but will do in the next few minutes.
If they're not, I agree it should be extended to Linux as well 👍🏻
