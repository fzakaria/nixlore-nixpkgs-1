From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Tue, 25 Jun 2024 15:36:40 +0000
Message-ID: <322000.c2189284481@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2189284481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `PATH` and `XDG_DATA_DIRS` might be one of those things that make sense to introduce unconditionally, to reproduce `/usr/bin` and `/usr/share` being available to user services on FHS distros out of the box.

But as we noticed above, this option will not help anyone – Wayland desktops will not run the Xsession wrapper, and the X-based desktops typically invoke [`dbus-update-activation-environment`](https://dbus.freedesktop.org/doc/dbus-update-activation-environment.1.html) themselves (which is what we probably would want instead of `systemd import-environment`).

A proper solution might be replacing the use of `pam_env` in `environment.sessionVariables` with systemd [environment generators](https://www.freedesktop.org/software/systemd/man/latest/systemd.environment-generator.html). That way, services would have the environment variables without needing to import anything.
