From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] sdl2-compat: init at 2.30.51
Date: Tue, 04 Feb 2025 04:57:23 +0000
Message-ID: <375938.c2632879859@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938#issuecomment-2632879859
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any ideas which SDL2-using package would be ideal to use for this?

`monado` may be a good choice. Plus, it already has a NixOS test that we could copy (and I'm *pretty sure* it shows an SDL window)

Alternatively, we could use one of the [upstream tests](https://github.com/libsdl-org/sdl2-compat/tree/main/test). I do this in the SDL3 package [here](https://github.com/NixOS/nixpkgs/blob/95ea544c84ebed84a31896b0ecea2570e5e0e236/pkgs/by-name/sd/sdl3/package.nix#L183-L208) for example, and use it in the [NixOS test](https://github.com/NixOS/nixpkgs/blob/95ea544c84ebed84a31896b0ecea2570e5e0e236/nixos/tests/sdl3.nix)

> Would it make sense to provide a symlink matching the original pkgconfig name to aid in replacing packages' use of SDL2 with sdl2-compat?

I don't think so. The sdl2-compat pkgconfig file has a `Provides: sdl2` line, so it should be picked up by pkgconfig all the same. I'd imagine upstream also intentionally chose to use this filename, and distributions like [Fedora](https://packages.fedoraproject.org/pkgs/sdl2-compat/sdl2-compat-devel/fedora-rawhide.html#files) and [Arch](https://archlinux.org/packages/extra/x86_64/sdl2-compat/) have followed it as well
