From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.displayManager.defaultSession does not work with gdm when using hyprland or sway
Date: Sun, 12 Jan 2025 15:41:59 +0000
Message-ID: <334404.c2585784024@nixpkgs.nixlore.dev>
In-Reply-To: <334404@nixpkgs.nixlore.dev>
References: <334404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334404#issuecomment-2585784024
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this issue today, I was able to make gdm start hyprland on autologin after adding this to my config:

```nix
systemd.services."autovt@tty1".enable = false;
systemd.services."getty@tty1".enable = false;
```

Ref: https://nixos.wiki/wiki/GNOME#automatic_login
