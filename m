From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use screen capture with wayland KDE
Date: Thu, 23 Jan 2025 14:44:38 +0000
Message-ID: <375421.c2609998943@nixpkgs.nixlore.dev>
In-Reply-To: <375421@nixpkgs.nixlore.dev>
References: <375421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375421#issuecomment-2609998943
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solved it, I had the v5 portal running for some reason, I removed everything as you suggested it still didn't work, but when I added this

```nix
    xdg.portal.extraPortals = [
      pkgs.kdePackages.xdg-desktop-portal-kde
    ];
```

it worked!

thanks!


-------
EDIT:

I did not need the `xdg.portal.extraPortals` it works without it, I think I just didn't reboot the pc the first time, or I just had it somehow in cache. Since I Removed this, and it worked, and it also kept working after a reboot.

@oxalica  thank you so much for the help 🙇
