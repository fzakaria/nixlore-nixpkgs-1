From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Sun, 07 Jan 2024 23:45:30 +0000
Message-ID: <279434.c1880221673@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-1880221673
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just compared the output of `env` in a terminal emulator to the output of `sudo strings /proc/<service-pid>/environ` and the following (possibly relevant-ish) environment variables are missing:
- `DBUS_STARTER_ADDRESS`
- `DBUS_STARTER_BUS_TYPE`
- `DISPLAY`
- `GNOME_SETUP_DISPLAY`
- `SESSION_MANAGER`
- `WAYLAND_DISPLAY`
- `XAUTHORITY`

Various xdg environment variables, nix, gdm, gio, etc. variables are set though. Including `DESKTOP_SESSION`, `GTK_PATH` and the like.
