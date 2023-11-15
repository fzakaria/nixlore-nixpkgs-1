From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: make `aplay` find pipewire's ALSA library
Date: Wed, 15 Nov 2023 07:26:20 +0000
Message-ID: <267069.rc1393759354@nixpkgs.nixlore.dev>
In-Reply-To: <267069.rc1392547605@nixpkgs.nixlore.dev>
References: <267069@nixpkgs.nixlore.dev> <267069.rc1392547605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267069#discussion_r1393759354
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-utils/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-utils/default.nix
> @@ -1,5 +1,18 @@
> [...]
> +{ lib, stdenv, fetchurl, fetchpatch, alsa-lib, alsa-plugins, gettext, makeWrapper, ncurses, libsamplerate, pciutils, which, fftw, pipewire, symlinkJoin }:
> +
> +let
> +  plugin-packages = [ alsa-plugins pipewire.lib ];
> +
> +  # Create a directory containing symlinks of all ALSA plugins. This
> +  # is necessary because ALSA_PLUGIN_DIR must reference only one
> +  # directory:

I applied your suggestion but I don't understand it. What do you mean by "accessibility" in this context?
