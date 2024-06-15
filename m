From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sat, 15 Jun 2024 16:05:34 +0000
Message-ID: <319865.c2170085794@nixpkgs.nixlore.dev>
In-Reply-To: <319865@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#issuecomment-2170085794
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it makes sense to do it here or have a separate module for this, but I also noticed that VDPAU doesn't pick the `radeonsi` driver on most Wayland compositors, as it relies on DRI2 to find the right one. (See [its source code](https://gitlab.freedesktop.org/vdpau/libvdpau/-/blob/2afa3f989af24a922692ac719fae23c321776cdb/src/vdpau_wrapper.c#L121-133))
The best workaround for this seems to be to set `VDPAU_DRIVER=radeonsi` as an environment variable. I have [this NixOS module](https://github.com/Scrumplex/pkgs/blob/c1a9f2c2c7a5d8e13a2fb9e71227b32402c839fb/modules/nixos/vdpau.nix) for this purpose and I'd be happy to upstream it if it makes sense to have as a separate module.
