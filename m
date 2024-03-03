From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 13:18:48 +0000
Message-ID: <291913.c1975159089@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#issuecomment-1975159089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if the GNOME folks have some useful information on what parts of `services.xserver.enable = true` are needed for a pure Wayland session, given that GDM/GNOME already lacks the assertion

That shouldn't be that hard, we basically need the following but in another PR:

```nix
hardware.opengl.enable = mkDefault true;
environment.systemPackages = with pkgs; [ nixos-icons xdg-utils ];
xdg = {
  autostart.enable = true;
  icons.enable = true;
  menus.enable = true;
  mime.enable = true;
};
# The default max inotify watches is 8192.
# most apps require a good number of inotify watches,
# the value below is used by default on several other distros.
boot.kernel.sysctl."fs.inotify.max_user_instances" = mkDefault 524288;  boot.kernel.sysctl."fs.inotify.max_user_watches" = mkDefault 524288;
systemd.defaultUnit = "graphical.target";
fonts.enableDefaultPackages = mkDefault true;
```

> should support running on Wayland without the X server too.

I leave that up to the gnome people. If I didn't do a mistake, there should be no change in functionality and all other display manager need to opt into the new things in explicitly.
