From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Fri, 13 Sep 2024 11:59:07 +0000
Message-ID: <297434.c2348783988@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2348783988
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those still following this PR, or those arriving here in the future: I finally found out why the `graphical-session.target` is starting too early, causing all kinds of errors with graphical tools starting before the window manager is ready.

It's caused by this line:
https://github.com/NixOS/nixpkgs/blob/fafef5049e2a7bcc36802e1ce72cd2f51d386388/nixos/modules/services/x11/display-managers/default.nix#L48
This is meant to be helping in case the user starts a window manager without built-in systemd support. However, since Hyprland is not in the list (although I think it should be), and neither is Qtile (my main), in those cases the problem described above happens.

The solution:
```nix
systemd.services.display-manager.environment.XDG_CURRENT_DESKTOP = "X-NIXOS-SYSTEMD-AWARE";
```

Additionally, I added the following line in my Qtile autostart script, to make sure `graphical-session.target` is reached after Qtile finishes starting up and the tray is available:
```bash
( sleep 1 && systemctl --user start nixos-fake-graphical-session.target ) &
```
