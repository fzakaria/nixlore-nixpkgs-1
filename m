From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Sun, 14 Jan 2024 20:56:46 +0000
Message-ID: <267259.c1891069954@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1891069954
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When trying to use this package, I'm getting the following crash:
> 
> ```
>   File "/nix/store/lhgzgiiydx87gygn65wq021sw7487k1x-python3.11-keyring-24.3.0/lib/python3.11/site-packages/keyring/backends/SecretService.py", line 43, in priority
>     raise RuntimeError(
> RuntimeError: The Secret Service daemon is neither running nor activatable through D-Bus
> ```
> 
> I'm on NixOS 23.11, using i3 and Home Manager, with `services.gnome-keyring.enable = true;` in my home.nix.
> 
> Does anyone have any hints on what could be going wrong here?

It appears to me that you only enabled gnome-keyring in home-manager (home.nix), correct?
I would recommend to also enable the nixos-option (https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/desktops/gnome/gnome-keyring.nix) as you can see this provides the wrapper and other dependencies and was always enabled in my tests. (gnome/sway but not recent)
