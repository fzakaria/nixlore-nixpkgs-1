From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.gvfs: 'pkexec not found' when nautilus uses gvfsd-admin
Date: Wed, 15 Jan 2025 08:25:21 +0000
Message-ID: <373718.c2591919755@nixpkgs.nixlore.dev>
In-Reply-To: <373718@nixpkgs.nixlore.dev>
References: <373718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373718#issuecomment-2591919755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot add `pkexec` as a dependency since it needs to be `suid`, which is not allowed in Nix store. On NixOS, it is available as `/run/wrappers/bin/pkexec` so it needs to be picked from `PATH`.

If you are building your own desktop environment, you need to make sure `PATH` is properly passed to systemd services. One way to do that is:

https://github.com/NixOS/nixpkgs/blob/69d35dcd362ab8e7346c2d504e2f7649ef9d6e29/nixos/modules/programs/wayland/hyprland.nix#L92-L96

Or you can do something like:

https://github.com/NixOS/nixpkgs/blob/c27d21a9e7c183513ca0d2a7040e6c41a4fb173e/nixos/modules/services/x11/window-managers/i3.nix#L13-L14

----

Also, in the future, please file issues to our issue tracker first unless you are sure they are reproducible in other distros. NixOS has pretty specific packaging which does not translate to other distros.
