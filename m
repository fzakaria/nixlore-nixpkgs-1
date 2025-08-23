From: "bryce-hoehn" <bryce-hoehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Favorites not reloading
Date: Sat, 23 Aug 2025 00:55:34 +0000
Message-ID: <414909.c3216038215@nixpkgs.nixlore.dev>
In-Reply-To: <414909@nixpkgs.nixlore.dev>
References: <414909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414909#issuecomment-3216038215
X-GitHub-Login: bryce-hoehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have fixed the initial issue for me without the side effect that @pbek described:

```
  system.userActivationScripts = {
    "restart-plasma" = ''
        ${pkgs.xdg-utils}/bin/xdg-desktop-menu forceupdate
      '';
  };
```
