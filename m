From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Sat, 05 Oct 2024 08:32:26 +0000
Message-ID: <346016.c2394980937@nixpkgs.nixlore.dev>
In-Reply-To: <346016@nixpkgs.nixlore.dev>
References: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016#issuecomment-2394980937
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My starting point was to overlay the package of homepage-dashboard from nixos-unstable with a single purpose of fixing cache generation issues, which were present earlier. nixos-unstable was pinned somewhere around fixes done by @jnsgruk. homepage-dashboard was `v0.9.6` at this point.

A little bit later, I've updated the nixos-unstable input to include fixes for other apps, which also updated homepage-dashboard to `v0.9.10.` This is when I've encountered the issue mentioned in this thread.

My OS is on 24.05 channel and this is how I implemented fixes for homepage-dashboard from unstable:

```nix
  services.homepage-dashboard = {
    enable = true;
    package = pkgs.unstable.homepage-dashboard;
    ...
  };

  systemd.services.homepage-dashboard = {
    environment = {
      HOMEPAGE_CACHE_DIR = "/var/cache/homepage-dashboard";
      # LOG_LEVEL = "debug";
    };
    serviceConfig = { CacheDirectory = "homepage-dashboard"; };
  };
```

Thank you all for replies, I'll try to reproduce this on non-nixos system and fill an issue to upstream when I have spare time to do so.
