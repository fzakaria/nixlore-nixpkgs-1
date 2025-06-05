From: "adrianopol" <adrianopol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver: password initialization failed
Date: Thu, 05 Jun 2025 14:33:50 +0000
Message-ID: <402969.c2944781992@nixpkgs.nixlore.dev>
In-Reply-To: <402969@nixpkgs.nixlore.dev>
References: <402969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402969#issuecomment-2944781992
X-GitHub-Login: adrianopol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd enabled xscreensaver with home-manager via `services.xscreensaver.enable = true;`
> 
> If I understand correctly, adding the following line to my system-wide config should fix the problem?
> 
> `security.pam.services.xscreensaver.enable = true;`

Hi, I've tried different combinations, and came up with the following:

```
services.xserver.desktopManager.xfce.enableScreensaver = false; # don't enable xfce4-screensaver, use xscreensaver instead
services.xscreensaver.enable = true; # start xscreensaver on login
security.pam.services.xscreensaver.enable = true; # allow password authentication method to unlock the screen
environment.systemPackages = with pkgs; [
  ...
  xscreensaver
  ...
]; # or use home-manager
```

Listing `xscreensaver` package explicitly was crucial for this configuration. Just enabling `services.xscreensaver.enable` was not enough. I can re-check if needed.
