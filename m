From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA proprietary drivers fail on Wayland with the latest Linux kernel in NixOS unstable (24.11)
Date: Tue, 24 Sep 2024 10:28:47 +0000
Message-ID: <343774.c2370883018@nixpkgs.nixlore.dev>
In-Reply-To: <343774@nixpkgs.nixlore.dev>
References: <343774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2370883018
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @ccicnce113424,
> 
> > I'd like to try this trick, but I am a beginner with NixOS, and I don't know how to apply patches to the open kernel module.
> 
> I added the kernel params according to [pbo's reply](https://bbs.archlinux.org/viewtopic.php?pid=2196837#p2196837) to my configuration.
> 
> > using initcall_blacklist=simpledrm_platform_driver_init : simpledrm isnt loaded, tty is black with [drm] User-defined mode not supported: "1920x1080" , but if I enter login, password and launch Hyprland blindy it works.
> 
> ```nix
> boot.kernelParams = [
>   "initcall_blacklist=simpledrm_platform_driver_init"
> ]
> ```
> 
> And I can confirm that the tty is black (sad) but the desktop environment (kde-wayland for me) works.

I tried it and the result was exactly the same. So this should be an error in the NVIDIA kernel module, unrelated to SDDM, KDE, and KWin.
