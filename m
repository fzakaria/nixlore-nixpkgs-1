From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewiredoes not correctly include dev output, thus rendering it unusable
Date: Sun, 19 Nov 2023 12:54:06 +0000
Message-ID: <268100.c1817846850@nixpkgs.nixlore.dev>
In-Reply-To: <268100@nixpkgs.nixlore.dev>
References: <268100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268100#issuecomment-1817846850
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the same behaviour here as [Debian](https://packages.debian.org/bookworm/amd64/libpipewire-0.3-dev/filelist) & [Fedora](https://packages.fedoraproject.org/pkgs/pipewire/pipewire-devel/fedora-rawhide.html#files), the versioning is intentional by upstream. Does any other distro mess with the header locations which causes you to expect something else?

 > 2. try to embed it in a C++ application like this --> header not found
>     #include <pipewire/pipewire.h>

> Temporary measures taken:
> correct using CPATH in a shellHook

In general, consider using `pkg-config` to get cflags & ldflags for dependencies, i.e. `pkg-config --cflags libpipewire-0.3`. I would expect the same to be necessary on other distros, and pipewire's own wireplumber subproject [uses this pkg-config to find & use libpipewire](https://gitlab.freedesktop.org/pipewire/wireplumber/-/blob/74d3b550d3e7e4899ec2a8d32081c53de30f72d7/meson.build#L52).
