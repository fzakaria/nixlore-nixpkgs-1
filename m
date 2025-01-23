From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use screen capture with wayland KDE
Date: Thu, 23 Jan 2025 05:45:30 +0000
Message-ID: <375421.c2608912352@nixpkgs.nixlore.dev>
In-Reply-To: <375421@nixpkgs.nixlore.dev>
References: <375421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375421#issuecomment-2608912352
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asosnovsky
> And a reboot didn't help, it seems like I am missing this `zkde_screencast_unstable_v1`.

Both of unstable and 24.11 are using KDE 6.2.5, so I'm sure the functionality exists. It's probably because they disagree on the protocol/version to use. In the issue description, it includes a `pkgs.xdg-desktop-portal-kde` which is for KDE 5, while also enabling plasma6. This seems wrong to me.

> ```
>     xdg.portal.extraPortals = [
>       pkgs.xdg-desktop-portal-kde
>       pkgs.kdePackages.kwallet
>     ];
> ```

It should be `pkgs.kdePackages.xdg-desktop-portal-kde` and it is automatically implied by `services.desktopManager.plasma6.enable = true;`. Actually, my config does not mention a single word of `portal` and it's working out of box.

Could you remove every explicit portal-related configs (everything under `xdg.portal` and mentions of `pkgs.*portal*`), only leaving `plasma6.enable = true` to retry the default config? You may need another reboot to restart the portal.

If it still does not work. Could you run `pgrep -a xdg-desktop-po` and `pgrep -a kwin_wayland` to see if they are on the same version? Their command path should contain their versions, which should both be like `/nix/store/*-6.2.5/*` for latest nixos-24.11.
