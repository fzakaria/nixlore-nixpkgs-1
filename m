From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: make `aplay` find pipewire's ALSA library
Date: Thu, 16 Nov 2023 02:19:23 +0000
Message-ID: <267069.rc1395072160@nixpkgs.nixlore.dev>
In-Reply-To: <267069.rc1394756048@nixpkgs.nixlore.dev>
References: <267069@nixpkgs.nixlore.dev> <267069.rc1394756048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267069#discussion_r1395072160
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
> @@ -1,5 +1,17 @@
> -{lib, stdenv, fetchurl, fetchpatch, alsa-lib, gettext, makeWrapper, ncurses, libsamplerate, pciutils, which, fftw}:
> -
> +{ lib, stdenv, fetchurl, fetchpatch, alsa-lib, alsa-plugins, gettext, makeWrapper, ncurses, libsamplerate, pciutils, which, fftw, pipewire, symlinkJoin }:
> +
> +let

> Would that satisfy your needs?

Testing against null is discouraged - it is a source of heisenbugs, [as happened in Emacs a long time ago](https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567661913).

The recommended approach is to use a Boolean guard, something like  `withPipewireLib ? true`.

Besides, OK to me.

> What should be the default value?

True by default is fine, since Pipewire is stable ans not too huge.
