From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: stop propagating wrapped tools
Date: Fri, 28 Feb 2025 23:28:31 +0000
Message-ID: <385933.c2691713781@nixpkgs.nixlore.dev>
In-Reply-To: <385933@nixpkgs.nixlore.dev>
References: <385933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385933#issuecomment-2691713781
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and working.

What i did:
- fetched your nixpkgs fork as a flake input
- created nixpkgs overlay that replaced my uwsm with the one from your fork
- rebuilt my system and tested with the following commands:
```sh
# this shows that previously all the propagatedInputs were in my PATH
❯ echo "$PATH" | tr ':' '\n'
/home/blazp/.config/carapace/bin
/run/wrappers/bin
/home/blazp/.local/share/flatpak/exports/bin
/var/lib/flatpak/exports/bin
/home/blazp/.nix-profile/bin
/home/blazp/.local/state/nix/profile/bin
/etc/profiles/per-user/blazp/bin
/nix/var/nix/profiles/default/bin
/run/current-system/sw/bin
/nix/store/8qp4dnhf02xg43c3yrqc63ivhxwhk950-util-linux-2.40.4-bin/bin
/nix/store/x9xiy1gq0l1bvhklp4v73lcd8ilidc7d-newt-0.52.24/bin
/nix/store/9saxpxh61mqd03vl0n7a998qf8l87l06-libnotify-0.8.3/bin
/nix/store/4k90qpzh1a4sldhnf7cxwkm9c0agq4fp-bash-interactive-5.2p37/bin
/nix/store/83a0wfzmb0v5bzr5bv0zvx14g733x3dv-systemd-257.2/bin
/nix/store/9f05pgmsqwyf1nwvqm94da1p4bx5xdp4-python3-3.12.9-env/bin
/nix/store/0cdc1p45p88kr1x3mkwp04fz894gp9az-dmenu-5.3/bin
/home/blazp/.local/bin

# now reload the shell
❯ su myuser
Password:

# the propagatedInputs are gone
❯ echo "$PATH" | tr ':' '\n'
/home/blazp/.config/carapace/bin
/run/wrappers/bin
/home/blazp/.local/share/flatpak/exports/bin
/var/lib/flatpak/exports/bin
/home/blazp/.nix-profile/bin
/nix/profile/bin
/home/blazp/.local/state/nix/profile/bin
/etc/profiles/per-user/blazp/bin
/nix/var/nix/profiles/default/bin
/run/current-system/sw/bin

# UWSM still works
❯ uwsm --help
usage: .uwsm-wrapped [-h] {subcommand} ...

Universal Wayland Session Manager.

Launches arbitrary wayland compositor via a set of systemd user units to provide graphical user session with environment management, XDG autostart support,
scoped application launch helpers, clean shutdown.

options:
  -h, --help    show this help message and exit

Action subcommands:
  {subcommand}
    select      Select default compositor entry
    start       Start compositor
    stop        Stop compositor
    finalize    Export variables from compositor, notify systemd of unit startup.
    app         Application unit launcher
    check       Performs state checks
    aux         Auxiliary functions

See "uwsm {subcommand} -h" for further help on each subcommand.

See "man uwsm" for more detailed info on integration and operation.
```
