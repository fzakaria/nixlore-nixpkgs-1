From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xdg-desktop-portal-wlr screen recording doesn't work on sway.
Date: Sat, 23 May 2026 00:49:05 +0000
Message-ID: <393555.c4523589507@nixpkgs.nixlore.dev>
In-Reply-To: <393555@nixpkgs.nixlore.dev>
References: <393555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393555#issuecomment-4523589507
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on dwl.

xdg-desktop-portal-wlr log
```
○ xdg-desktop-portal-wlr.service - Portal service (wlroots implementation)
     Loaded: loaded (/etc/systemd/user/xdg-desktop-portal-wlr.service; linked-runtime; preset: ignored)
    Drop-In: /nix/store/qddd4b4lydrscyrhjgnf7nchfg5ih1hh-user-units/xdg-desktop-portal-wlr.service.d
             └─overrides.conf
     Active: inactive (dead)

May 23 01:43:42 gmktecK8 systemd[1512]: Portal service (wlroots implementation) skipped, unmet condition check ConditionEnvironment=WAYLAND_DISPLAY
May 23 01:43:42 gmktecK8 systemd[1512]: Portal service (wlroots implementation) skipped, unmet condition check ConditionEnvironment=WAYLAND_DISPLAY
May 23 01:43:42 gmktecK8 systemd[1512]: Portal service (wlroots implementation) skipped, unmet condition check ConditionEnvironment=WAYLAND_DISPLAY
```

on [dwl module](https://github.com/NixOS/nixpkgs/blob/ee4a6d835bb9f77373a1f0a8294152f147ea66c8/nixos/modules/programs/wayland/dwl.nix#L13) we define
```
# Create wrapper script for dwl
    environment.etc."xdg/dwl-session" = {
      text = ''
        #!${pkgs.runtimeShell}
        # Import environment variables
        ${cfg.extraSessionCommands}
        # Setup systemd user environment
        systemctl --user import-environment DISPLAY WAYLAND_DISPLAY
        systemctl --user start dwl-session.target
        # Start dwl
        exec ${lib.getExe cfg.package}
      '';
      mode = "0755"; # Make it executable
    };
```
But even with WAYLAND_DISPLAY being imported at that point, it is not declared until dwl starts
