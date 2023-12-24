From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphite Theme does not apply in XFCE environment
Date: Sun, 24 Dec 2023 10:57:04 +0000
Message-ID: <276349.c1868489005@nixpkgs.nixlore.dev>
In-Reply-To: <276349@nixpkgs.nixlore.dev>
References: <276349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276349#issuecomment-1868489005
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I restarted. I noted it applies correctly on Thunar if I am on GNOME (as shown in the images above), but not if I am in XFCE... Maybe should I use xfconf settings? Is it possible to deploy by .nix file with home-manager the following xfconf settings? Maybe they could solve the issue in XFCE:
```
    xfconf-query -c xsettings -p /Net/ThemeName -s "$theme_name"
    xfconf-query -c xsettings -p /Net/IconThemeName -s "$icon_theme"
    xfconf-query -c xsettings -p /Gtk/CursorThemeName -s "$cursor_theme"
    xfconf-query -c xfwm4 -p /general/theme -s "Everblush-xfwm"

    # Iterate through the monitors and set the wallpaper
    for x in $(xfconf-query -c xfce4-desktop -lv | grep last-image | awk '{print $1}'); do xfconf-query -c xfce4-desktop -p $x -s $background_theme; done
```
