From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 13:28:11 +0000
Message-ID: <291913.c1975162176@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#issuecomment-1975162176
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That shouldn't be that hard, we basically need the following but in another PR:
> 
> ```nix
> hardware.opengl.enable = mkDefault true;
> environment.systemPackages = with pkgs; [ nixos-icons xdg-utils ];
> xdg = {
>   autostart.enable = true;
>   icons.enable = true;
>   menus.enable = true;
>   mime.enable = true;
> };
> # The default max inotify watches is 8192.
> # most apps require a good number of inotify watches,
> # the value below is used by default on several other distros.
> boot.kernel.sysctl."fs.inotify.max_user_instances" = mkDefault 524288;  boot.kernel.sysctl."fs.inotify.max_user_watches" = mkDefault 524288;
> systemd.defaultUnit = "graphical.target";
> fonts.enableDefaultPackages = mkDefault true;
> ```

Yes, that's what I meant above in one of the comments that's now folded. These are basically required to restore a working system when actually using the functionality of this PR. (The XDG stuff is already enabled by default though.)

> I leave that up to the gnome people. If I didn't do a mistake, there should be no change in functionality and all other display manager need to opt into the new things in explicitly.

Oh, I didn't mean that you should change something for GNOME, but that GNOME may already have some things that have been overlooked here because they seem to support running without the X server already.
