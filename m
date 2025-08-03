From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Sun, 03 Aug 2025 16:47:57 +0000
Message-ID: <344911.c3148546326@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-3148546326
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

No, adding random portals and envvars is not a fix, half of these are duplicates anyway if you actually use KDE.

Really the only envvar that makes a difference here is `NIXOS_XDG_OPEN_USE_PORTAL=1` but then you run into issues like #160923.
And you shouldn't even set this envvar manually, you really want to use `xdg.portal.xdgOpenUsePortal = true;` instead if you want `xdg-open` to respect portals config.
