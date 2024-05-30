From: "Kaisrlik" <Kaisrlik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 30 May 2024 07:40:58 +0000
Message-ID: <297434.c2138879202@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2138879202
X-GitHub-Login: Kaisrlik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested some more and found that other desktops don't even start. I enabled all of these:
> 
> ```
> programs.hyprland.enable = true;
> services.xserver.desktopManager.xfce.enable = true;
> services.xserver.windowManager.icewm.enable = true;
> services.xserver.desktopManager.cinnamon.enable = true;
> services.xserver.windowManager.qtile.enable = true;
> services.xserver.windowManager.awesome.enable = true;
> ```
> 
> Sadly, only Hyprland worked (somewhat, see previous comment). The rest didn't start and `ly` just showed this error on the terminal:
> 
> ```
> /run/current-system/sw/bin/bash: line 1: add: command not found
> /run/current-system/sw/bin/bash: line 1: :0: command not found
> ```

I've tested this and I was able to hit the issue as well. The problem is with missing `services.xserver.enable = true;`. Once the option is enabled it seems everything is working just fine (including hyprland).
