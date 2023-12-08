From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 23.05 & 23.11 Issues with Qt applications (dark theme and emoji rendering)
Date: Fri, 08 Dec 2023 21:38:28 +0000
Message-ID: <271879.c1847873580@nixpkgs.nixlore.dev>
In-Reply-To: <271879@nixpkgs.nixlore.dev>
References: <271879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271879#issuecomment-1847873580
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I can confirm @unclechu's keepassxc behavior.

Additionally, it seems like I'm facing a extende "dark-theme" issues on some KDE apps under GNOME with the same settings. The general theming in qt apps seems like a bit of a mess to me...
Can anyone approve the broken theming on the following apps following my settings?

## Additional context

My system configuration: [dotfiles.nix](https://github.com/becknik/dotfiles.nix)

Settings for Qt integration (`nixos/gnome.nix:l.118`):
BackgroundNormal=#2E2E2E

```nix
  ## Leftover KDE Support
  qt = {
    enable = true;
    platformTheme = "gnome"; # leverages qgnomeplatform package; redundant due to gnome.core-os-services
    style = "adwaita-dark";
  };
```

`~/.config/kdeglobals`:
```ini
[Colors:View]
BackgroundNormal=#2E2E2E

[General]
TerminalApplication=gnome-terminal

[KDE]
ShowDeleteCommand=false
```

## Screenshots

libsForQt5.gwenview:

![Screenshot from 2023-12-08 22-16-05](https://github.com/NixOS/nixpkgs/assets/78054557/47087167-a9f0-4915-8716-5472f3435d17)

libsForQt5.konsole:

![Screenshot from 2023-12-08 22-16-21](https://github.com/NixOS/nixpkgs/assets/78054557/f335ac1f-0301-4d32-aeeb-83fca7b1cdba)

libsForQt5.okular:

![Screenshot from 2023-12-08 22-21-09](https://github.com/NixOS/nixpkgs/assets/78054557/52037801-4b1e-4b2e-904c-89092b8e61c2)

libsForQt5.kate:

![Screenshot from 2023-12-08 22-14-34](https://github.com/NixOS/nixpkgs/assets/78054557/37840783-9686-4a11-a3fb-41b81bebeaf0)

libsForQt5.kate (without the `BackgroundNormal=#2E2E2E` value in `~/.config/kdeglobals`):

![image](https://github.com/NixOS/nixpkgs/assets/78054557/4be6b02c-9b7b-44f1-bb4c-a2462138184b)


kwrite:

![Screenshot from 2023-12-08 22-20-29](https://github.com/NixOS/nixpkgs/assets/78054557/3743ff8c-2a83-4f38-8413-fac0cfd2bbde)

## Properly themed apps

- dolphin
- krita
- qtikz

> On my system, just tried out a few ones

Additionally notifying the maintainers of the `qt.nix` file: @romildo @thiagokokada
