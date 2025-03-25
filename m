From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 25 Mar 2025 01:04:35 +0000
Message-ID: <359533.c2749772856@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2749772856
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@JRodez](https://github.com/JRodez)
> 
> I think I have a better approach using `systemd-tmpfiles`:
> 
>   systemd.tmpfiles.rules = [
>     "L+ /usr/share/xdg-desktop-portal/portals - - - - /run/current-system/sw/share/xdg-desktop-portal/portals "
>     "L+ /usr/libexec/xdg-desktop-portal-kde - - - - /run/current-system/sw/libexec/xdg-desktop-portal-kde "
>     "L+ /usr/libexec/xdg-desktop-portal - - - - /run/current-system/sw/libexec/xdg-desktop-portal "
>   ];

Instead of this, you may prefer [`envfs`](https://github.com/Mic92/envfs?tab=readme-ov-file#installation-in-nixos) ?
