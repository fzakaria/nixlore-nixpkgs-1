From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 18:33:58 +0000
Message-ID: <333923.rc1759787920@nixpkgs.nixlore.dev>
In-Reply-To: <333923.rc1759769154@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.rc1759769154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759787920
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -3,20 +3,20 @@
> [...]
>  , alsaSupport ? lib.hasSuffix "linux" stdenv.hostPlatform.system && !nixosTestRunner && !minimal
> -, pulseSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, libpulseaudio
> -, pipewireSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, pipewire
> -, sdlSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, SDL2, SDL2_image
> -, jackSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, libjack2
> -, gtkSupport ? !stdenv.isDarwin && !xenSupport && !nixosTestRunner && !minimal, gtk3, gettext, vte, wrapGAppsHook3
> +, pulseSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal && lib.meta.availableOn stdenv.hostPlatform libpulseaudio, libpulseaudio
> +, pipewireSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal && !stdenv.hostPlatform.isStatic, pipewire

Pipewire can't be built statically, even if you can build all the dependencies (I've tried) so it would make sense for it to be marked unsupported directly.
