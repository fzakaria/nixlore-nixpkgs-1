From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Mon, 09 Sep 2024 14:27:59 +0000
Message-ID: <339069.rc1750377776@nixpkgs.nixlore.dev>
In-Reply-To: <339069.rc1743573675@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev> <339069.rc1743573675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#discussion_r1750377776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -245,6 +245,9 @@ in {
>      xdg.portal.configPackages = mkDefault [kdePackages.xdg-desktop-portal-kde];
>      services.pipewire.enable = mkDefault true;
>  
> +    # Enable screen reader by default
> +    services.orca.enable = mkDefault true;

> ISO size is better than people not being able to use the system.

IMO if you live in a country with embarrassingly slow internet aka Germany I'd rather take the 1.8GB Plasma 5 ISO than the current 3.2GB Plasma 6 one.

IMO we should probably do a more minimal GUI installer and a complete one which maybe is only there for stable to save some storage.

> KDE also explicitly say that distros should include Orca

That also mentions the following things we don't do:
- enable iio-sensor-proxy
- install icoutils 
- we install maliit only in the ISO, not a default plasma installation https://github.com/NixOS/nixpkgs/blob/7fa0c16b94c39c3a3462ca710c968a4617349155/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix#L23-L24
- enable switcheroo-control
- we don't enable kdeconnect by default or open its ports in the firewall
- I don't think we enable module-x11-bell by default (didn't double check)
- or set the recommended firefox configuration, not even in programs.firefox
