From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Mon, 24 Mar 2025 12:24:13 +0000
Message-ID: <359533.c2747953020@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2747953020
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JRodez 

I think I have a better approach using `systemd-tmpfiles`:

```nix
  systemd.tmpfiles.rules = [
    "L+ /usr/share/xdg-desktop-portal/portals - - - - /run/current-system/sw/share/xdg-desktop-portal/portals "
    "L+ /usr/libexec/xdg-desktop-portal-kde - - - - /run/current-system/sw/libexec/xdg-desktop-portal-kde "
    "L+ /usr/libexec/xdg-desktop-portal - - - - /run/current-system/sw/libexec/xdg-desktop-portal "
  ];
```
