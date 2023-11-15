From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: make `aplay` find pipewire's ALSA library
Date: Wed, 15 Nov 2023 20:25:24 +0000
Message-ID: <267069.rc1394756048@nixpkgs.nixlore.dev>
In-Reply-To: <267069.patch.58ad5afdecee@nixpkgs.nixlore.dev>
References: <267069@nixpkgs.nixlore.dev> <267069.patch.58ad5afdecee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267069#discussion_r1394756048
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

Does not this code makes  ALSA  dependent on Pipewire, when they are not really dependent? It should be optional and configurable somehow.
