From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: opening links does't work for Firefox in Wayland.
Date: Wed, 31 Jul 2024 14:53:08 +0000
Message-ID: <330916.c2260713326@nixpkgs.nixlore.dev>
In-Reply-To: <330916@nixpkgs.nixlore.dev>
References: <330916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330916#issuecomment-2260713326
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an xdg portal configured? I believe this is essential for this type of thing

Yeah, relevant NixOS config: 
```
# XDG Desktop Portals
  xdg.portal = {
    enable = true;
    config.common.default = "kde";
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
```
> Can't reproduce. Do you have XDG configured properly? (e.g. `xdg-utils` is installed/`xdg-open` exists, XDG portal is set correctly, etc.)
> 
> EDIT: Here's a working example on my machine: https://youtu.be/0rf_Hq3WDKw

I think it's set correctly, but I'm not too brushed up on XDG:
```
$ nix-store --query --requisites /run/current-system | grep xdg-utils
/nix/store/p5cvdpnby7ix97cf498n670b7nxwwdnh-xdg-utils-1.2.1
/nix/store/pksajprgby78kldq6qfw21k4scm9v2cq-xdg-utils-1.2.1
```
Running `xdg-open example.com` also works as expected.
Are you in a Wayland session? It would be a much more weird issue than I expected if it really happens only on my system.


> It might also be interesting to see if there is any log output when you try to reproduce this issue.
> 
> I had a similar issue with Firefox using Steam before, as Steam's runtime was conflicting with some dynamically loaded library of Firefox, which was evident by starting Steam in a terminal.

Nope, can't get any errors in the terminal. It just fails silently.
I tried making a video showing everything that I get with the steps in my report:

https://github.com/user-attachments/assets/7fe9ef41-0f0f-4591-baa9-2dc8c74b0949

Hope it helps.
