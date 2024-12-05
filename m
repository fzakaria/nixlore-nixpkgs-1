From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module - tray icon not loading and apps.json created as read-only.
Date: Thu, 05 Dec 2024 15:43:10 +0000
Message-ID: <361790.c2520667260@nixpkgs.nixlore.dev>
In-Reply-To: <361790@nixpkgs.nixlore.dev>
References: <361790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361790#issuecomment-2520667260
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @velen2077 `apps.json` not being writable may be because Sunshine seems to be copying it from the assets directory in tne Nix store, where it is not writable. See [this line](https://github.com/LizardByte/Sunshine/blob/af8ef237ad0b890e10b25a6184e2d095f9e2a260/src/config.cpp#L947) and
> 
> ```
> ❯ ll result/assets
> .r--r--r--  552 root 31 Dec  1969  apps.json
> .r--r--r--  680 root 31 Dec  1969  box.png
> .r--r--r-- 8.7k root 31 Dec  1969  desktop-alt.png
> .r--r--r-- 8.2k root 31 Dec  1969  desktop.png
> dr-xr-xr-x    - root 31 Dec  1969  shaders
> .r--r--r--  25k root 31 Dec  1969  steam.png
> dr-xr-xr-x    - root 31 Dec  1969  web
> ```
> 
> The copied file seems to inherit the permissions of the one in the store; not sure of an easy way around this other than maybe a patch? But would rather not add more complexity to the build. Possible we could also try to upstream it.
> 
> As for the tray icon, it does work for me with `capSysAdmin = true` on Plasma + Wayland, but per [this upstream issue](https://github.com/LizardByte/Sunshine/issues/3253) seems like I may be an outlier. Can you try having Sunshine use `boost` 1.85 as mentioned in that issue by
> 
> ```
> services.sunshine.package = pkgs.sunshine.override {
>    boost = pkgs.boost185;
> };
> ```
> 
> and see if that makes a difference?

So with the boost 1.85 package, the icon appears as normal, but when clicking open Sunshine, nothing appears, and I get an error in the log file: `Warning: Couldn't open URL [https://localhost:47990]: System: No such file or directory`

I should probably add that I get that experience and error when CapSysAdmin is off (and icon loads as normal on the original package) too.
