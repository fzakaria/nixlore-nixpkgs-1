From: "rafag00" <rafag00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Sat, 05 Jul 2025 13:17:11 +0000
Message-ID: <344911.c3038914521@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-3038914521
X-GitHub-Login: rafag00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am also seeing this on arm64 NixOS.
>
> I managed to fix this on my plasma6 machine by adding the following to `configuration.nix`:
>
> ```
>   xdg = {
>     autostart.enable = true;
>     portal = {
>       enable = true;
>       extraPortals = [
>         pkgs.xdg-desktop-portal
>         pkgs.xdg-desktop-portal-gtk
>         pkgs.xdg-desktop-portal-kde
>       ];
>     };
>   };
> 
>   environment.systemPackages = with pkgs; [
>     ...
>     xdg-utils
>     xdg-desktop-portal
>     xdg-desktop-portal-gtk
>     xdg-desktop-portal-kde
>     ...
>   ];
> 
>   environment.sessionVariables = {
>     XDG_SESSION_TYPE = "wayland";
>     XDG_CURRENT_DESKTOP = "KDE";
>     XDG_SESSION_DESKTOP = "KDE";
>     GTK_USE_PORTAL = "1";
>     NIXOS_XDG_OPEN_USE_PORTAL = "1";
>   };
> ```
Hello, the issue still occurs with this additions to `configuration.nix`.
I changed `xdg-desktop-portal-kde` with `kdePackages.xdg-desktop-portal-kde` and also `libsForQt5.xdg-desktop-portal-kde`, as `xdg-desktop-portal-kde` is no longer in pkgs.

However I don't get the errors running `xdg-open`, as shown in the image below. It just opens the github desktop and does nothing.

https://github.com/user-attachments/assets/45ac122b-c66f-4b7b-8867-ff004b229453

### Metadata

`
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.05 (Warbler), 25.05.20250703.7a732ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/yhvvk386srxffsd7369j28lkfaav1bwp-source`
`
