From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot sign into plex-desktop - version `Qt_6.7' not found
Date: Thu, 19 Sep 2024 20:16:22 +0000
Message-ID: <342824.c2362097009@nixpkgs.nixlore.dev>
In-Reply-To: <342824@nixpkgs.nixlore.dev>
References: <342824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342824#issuecomment-2362097009
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, I'm sorry for opening a duplicate thread. When I was searching, I guess I forgot to remove 'is:open' from the filter.

I'm running Plasma6, which already sets:
```
xdg.portal = {
  enable = true;
  extraPortals = [ pkgs.kdePackages.xdg-desktop-portal-kde ];
};
```

So I went ahead and added:
```
xdg.portal = {
  extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  xdgOpenUsePortal = true;
};
```

After rebooting, it appears to be working now. Thank you for taking the time to look into this!
