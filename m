From: "forest-cat" <forest-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.displayManager.defaultSession does not work with gdm when using hyprland or sway
Date: Sun, 12 Jan 2025 16:38:55 +0000
Message-ID: <334404.c2585814111@nixpkgs.nixlore.dev>
In-Reply-To: <334404@nixpkgs.nixlore.dev>
References: <334404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334404#issuecomment-2585814111
X-GitHub-Login: forest-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hit this issue today, I was able to make gdm start hyprland on autologin after adding this to my config:
> 
> ```nix
> systemd.services."autovt@tty1".enable = false;
> systemd.services."getty@tty1".enable = false;
> ```
> 
> Ref: https://nixos.wiki/wiki/GNOME#automatic_login

It seemed like this issue was caused in my case by xfce somehow. After disabling xfce the option worked fine. I dont know what went wrong there and i stopped using nixos so i cant confirm your fix to be working for me. My fix was disabling xfce which is not a proper fix at all
