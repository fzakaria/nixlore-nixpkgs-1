From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox does not use dbus notifications under wayland
Date: Thu, 04 Apr 2024 14:33:19 +0000
Message-ID: <301362.c2037380777@nixpkgs.nixlore.dev>
In-Reply-To: <301362@nixpkgs.nixlore.dev>
References: <301362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301362#issuecomment-2037380777
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/848000/8d6b7c1d-70dc-4959-add6-fcbb7b855601)
I don't use HM, but I do have it working (`sway` + `fnott`).

For `mako`, I'm not sure if some similar setup is in fact needed as with `fnott`, but I figured I'd share the working config for completeness.

In my case, I have a `dbus` service set up for `fnott`:

```
$ cat ~/.local/share/dbus-1/services/fnott.service
```
```ini
[D-BUS Service]
Name=org.freedesktop.Notifications
Exec=/nix/store/71wg84fks45v02mfmrhlf7cxsma2n79a-fnott-1.4.1/bin/fnott
SystemdService=fnott.service
```

As well as a `dbus`-activated `systemd` user service:
```nix
  # nixos config
  systemd.user.services.fnott = {
    serviceConfig = {
      Type = "dbus";
      BusName = "org.freedesktop.Notifications";
      ExecStart = lib.getExe pkgs.fnott;
    };

    unitConfig = {
      After = [ "graphical-session-pre.target" ];
      PartOf = [ "graphical-session.target" ];
    };
  };
```

And ensured to export the following envvars to the `systemd`/`dbus` user session, via sway config:

```
exec_always dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP

exec_always systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
```
