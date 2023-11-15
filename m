From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: make `aplay` find pipewire's ALSA library
Date: Wed, 15 Nov 2023 20:48:58 +0000
Message-ID: <267069.rc1394781424@nixpkgs.nixlore.dev>
In-Reply-To: <267069.rc1394756048@nixpkgs.nixlore.dev>
References: <267069@nixpkgs.nixlore.dev> <267069.rc1394756048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267069#discussion_r1394781424
X-GitHub-Login: DamienCassou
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

I could certainly do something like:

```diff
@@ -1,7 +1,7 @@
 let
-  plugin-packages = [ alsa-plugins pipewire.lib ];
+  plugin-packages = [ alsa-plugins ] ++ lib.optional (pipewire != null) pipewire.lib;
 
   # Create a directory containing symlinks of all ALSA plugins.
```

Would that satisfy your needs?

What should be the default value? On one hand I understand that people shouldn't get unwanted dependencies. On the other hand, not including pipewire by default means that users of pipewire systems will get problems. FYI, we are talking about an additional 12MB for pipewire.lib.
