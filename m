From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce: wallpaper not set to ~/.background-image
Date: Sun, 14 Apr 2024 06:39:37 +0000
Message-ID: <265990.c2053932922@nixpkgs.nixlore.dev>
In-Reply-To: <265990@nixpkgs.nixlore.dev>
References: <265990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265990#issuecomment-2053932922
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/7206aa806399e9e3732e9bd5250d318234a4745f/nixos/modules/services/x11/desktop-managers/default.nix#L12

https://github.com/NixOS/nixpkgs/blob/7206aa806399e9e3732e9bd5250d318234a4745f/nixos/modules/services/x11/desktop-managers/default.nix#L76-L81

https://github.com/NixOS/nixpkgs/blob/7206aa806399e9e3732e9bd5250d318234a4745f/nixos/modules/services/x11/desktop-managers/xfce.nix#L148

If you use xfdesktop, you should use `xfconf-query` (or just `xfce4-settings-manager`) to set background.

If you have xfdesktop disabled via [`services.xserver.desktopManager.xfce.noDesktop`](https://search.nixos.org/options?channel=unstable&show=services.xserver.desktopManager.xfce.noDesktop), with 4ae12930f24eff5a06aa211063028c80385868ec (this is just merged) it will now try `feh` if you have `~/.background-image`, note that this still can be "not working" for some of the WMs if they try to set background another time *somewhere*.
