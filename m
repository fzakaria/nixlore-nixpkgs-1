From: "juliazero" <juliazero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM not localized when using Plasma 6
Date: Sun, 23 Jun 2024 09:52:31 +0000
Message-ID: <321520.c2184924428@nixpkgs.nixlore.dev>
In-Reply-To: <321520@nixpkgs.nixlore.dev>
References: <321520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321520#issuecomment-2184924428
X-GitHub-Login: juliazero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have sddm in English

My setup:

```nix
[...]
  boot = { 
    [...]
    plymouth.enable = true;
  };
  services.displayManager.sddm = {
    enable = true;
    #wayland.enable = true;
    settings = {
      General = {
       DisplayServer = "x11-user";
      };
    };
  };
  services.desktopManager.plasma6.enable = true;
  
  environment.systemPackages = with pkgs; [
    kdePackages.ktexteditor
    kdePackages.kate
  ]

  i18n = {
    defaultLocale = "pl_PL.UTF-8";
    supportedLocales = [ "pl_PL.UTF-8/UTF-8" ];
  };
  console = {
    font = "Lat2-Terminus16";
    keyMap = "pl";
  };
[...]
```

Terminal outputs
```bash
$ cat /etc/locale.conf 
LANG=pl_PL.UTF-8

$ locale
LANG=pl_PL.UTF-8
LC_CTYPE="pl_PL.UTF-8"
LC_NUMERIC="pl_PL.UTF-8"
LC_TIME="pl_PL.UTF-8"
LC_COLLATE="pl_PL.UTF-8"
LC_MONETARY="pl_PL.UTF-8"
LC_MESSAGES="pl_PL.UTF-8"
LC_PAPER="pl_PL.UTF-8"
LC_NAME="pl_PL.UTF-8"
LC_ADDRESS="pl_PL.UTF-8"
LC_TELEPHONE="pl_PL.UTF-8"
LC_MEASUREMENT="pl_PL.UTF-8"
LC_IDENTIFICATION="pl_PL.UTF-8"
LC_ALL=
```

```ini
$ cat /etc/sddm.conf
[General]
DefaultSession=plasma.desktop
DisplayServer=x11-user
GreeterEnvironment=LANG=C.UTF-8 QT_WAYLAND_SHELL_INTEGRATION=layer-shell
HaltCommand=/run/current-system/systemd/bin/systemctl poweroff
InputMethod=
Numlock=none
RebootCommand=/run/current-system/systemd/bin/systemctl reboot

[Theme]
Current=breeze
CursorSize=24
CursorTheme=breeze_cursors
FacesDir=/run/current-system/sw/share/sddm/faces
ThemeDir=/run/current-system/sw/share/sddm/themes

[Users]
HideShells=/run/current-system/sw/bin/nologin
HideUsers=nixbld1,nixbld10,nixbld11,nixbld12,nixbld13,nixbld14,nixbld15,nixbld16,nixbld17,nixbld18,nixbld19,nixbld2,nixbld20,nixbld21,nixbld22,nixbld23,nixbld24,nixbld25,nixbld26,nixbld27,nixbld28,nixbld29,nixbld3,nixbld30,nixbld31,nixbld32,nixbld4,nixbld5,nixbld6,nixbld7,nixbld8,nixbld9
MaximumUid=30000

[Wayland]
CompositorCommand=
EnableHiDPI=true
SessionDir=/nix/store/sy3lr76imyvi05a7768z8wk67hkp5k5h-desktops/share/wayland-sessions

[X11]
DisplayCommand=/nix/store/9nazk7vy5b8vnvlb9frk5z3p4ksq2lhr-Xsetup
DisplayStopCommand=/nix/store/vsyqfbw00a75wiif5ir9xikw5xbkamg8-Xstop
EnableHiDPI=true
MinimumVT=7
ServerPath=/nix/store/8q9z8anj7adxpr95gp5fnq1npkw1sxc9-xserver-wrapper
SessionCommand=/nix/store/xidn0a8plkvqmgi0nzzlifa90lxnvz4n-xsession-wrapper
SessionDir=/nix/store/sy3lr76imyvi05a7768z8wk67hkp5k5h-desktops/share/xsessions
XauthPath=/nix/store/zkwmmk5rim1haviqhx9ycdafkmd3671q-xauth-1.1.3/bin/xauth
XephyrPath=/nix/store/cn0xcxl4c2qhyfkbfx59iyjp4zc8rz2h-xorg-server-21.1.13/bin/Xephyr
```
Changing `GreeterEnvironment=LANG=C.UTF-8 [...]` to another locale via configuration.nix does not change the language, only the clock and date language.
