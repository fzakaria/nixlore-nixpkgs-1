From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use screen capture with wayland KDE
Date: Tue, 21 Jan 2025 04:38:34 +0000
Message-ID: <375421.c2603640505@nixpkgs.nixlore.dev>
In-Reply-To: <375421@nixpkgs.nixlore.dev>
References: <375421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375421#issuecomment-2603640505
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely remove these from your package list:

```
        wayland
        wayland-protocols
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
```

And the extra portals are not really doing anything for you here, I'd remove those as well.

Also, ensure you have pipewire and rtkit enabled:

```nix
security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
```

If you still face issues after correcting these issues and restarting, check the status and logs of the portal systemd user services if there's any issues there.
