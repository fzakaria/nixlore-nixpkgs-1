From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.qt6gtk2
Date: Sat, 19 Apr 2025 14:09:09 +0000
Message-ID: <399907.c2816722342@nixpkgs.nixlore.dev>
In-Reply-To: <399907@nixpkgs.nixlore.dev>
References: <399907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399907#issuecomment-2816722342
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vytskalt @lukegb Greetings, and sorry for the ping.

This builds properly with the overlay (`qt6gtk2-0.5-unstable-2025-03-04.drv`), but my system _(not using Flakes)_ still tries to build `qt6gtk2-0.2-unstable-2024-08-14.drv` and fails.

Any idea why that is?

```nix
{ config, pkgs, ... }: { nixpkgs.overlays = [

  (final: prev: {
    qt6Packages = prev.qt6Packages.overrideScope (_: kprev: {
      qt6gtk2 = kprev.qt6gtk2.overrideAttrs (_: {
        version = "0.5-unstable-2025-03-04";
        src = final.fetchFromGitLab {
          domain = "opencode.net";
          owner = "trialuser";
          repo = "qt6gtk2";
          rev = "d7c14bec2c7a3d2a37cde60ec059fc0ed4efee67";
          hash = "sha256-6xD0lBiGWC3PXFyM2JW16/sDwicw4kWSCnjnNwUT4PI=";
        };
      });
    });
  })

]; }
```

```
building Nix...
building the system configuration...
[ … ]
  /nix/store/jy4268flhk0b5bjs7bq5dancglz28mvl-qt6gtk2-0.5-unstable-2025-03-04.drv
  /nix/store/2f9i15c083y7yywqb3vvwh2gn6p5i1pm-qt6gtk2-0.5-unstable-2025-03-04_fish-completions.drv
[ … ]
  /nix/store/ffmb99v698hnjq3mq65k5psfhqvy9jnx-qt6gtk2-0.2-unstable-2024-08-14.drv
[ … ]
```

`error: builder for '/nix/store/ffmb99v698hnjq3mq65k5psfhqvy9jnx-qt6gtk2-0.2-unstable-2024-08-14.drv' failed with exit code 2`
