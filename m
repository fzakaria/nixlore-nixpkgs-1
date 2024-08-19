From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 06:35:07 +0000
Message-ID: <335625.c2295772444@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2295772444
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am asking for. Let's say a config file exists in `/etc/uwsm/config.json` (can be in any format to be honest, as long as it is convenient to generate using a nix expression, `ini` will also do https://noogle.dev/q?term=lib.generators.to)

```json
{
  "session-directory": "/nix/store/HASH-sessions/wayland-sessions"
  "exported-variables": "SWAYSOCK I3SOCK XCURSOR_SIZE XCURSOR_THEME"
  "extra-init": "/etc/uwsm/init-commands.sh"
  "default-session": "hyprland"
}
```

`uwsm` will export these variables to systemd/dbus environment at the end of its startup. Obviously variables like `XDG_CURRENT_DESKTOP`, `XDG_DATA_DIRS`, `PATH` should always be exported. (Related: https://github.com/Vladimir-csp/uwsm?tab=readme-ov-file#2-service-startup-notification-and-vars-set-by-compositor)

As for the session directory, uwsm will search through it first if `uwsm start Hyprland` is provided, then fallback to user environment paths.

`default-session` parameter could be used when starting something like `uwsm start default`.
