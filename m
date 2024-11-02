From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Sat, 02 Nov 2024 21:50:26 +0000
Message-ID: <352359.c2453170920@nixpkgs.nixlore.dev>
In-Reply-To: <352359@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#issuecomment-2453170920
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean you can now add something like that to all-packages.nix:
```
  telegram-desktop-without-webkitgtk = (telegram-desktop.override {
    withWebKitGTK = false;
  }).overrideAttrs(oldAttrs: {
    meta = oldAttrs.meta // { platforms = lib.platforms.linux };
  });
```
And the only (practical) difference to the wrapper will be that Hydra will build telegram-desktop two times for Linux. idk how big telegram-desktop is for Hydra, maybe there's no practical need in the additional wrapper and that's enough.
