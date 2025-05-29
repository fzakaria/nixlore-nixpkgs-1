From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.10.1 -> 0.10.3, xorgxrdp: 0.10.2 -> 0.10.4
Date: Thu, 29 May 2025 17:28:12 +0000
Message-ID: <409534.c2920085590@nixpkgs.nixlore.dev>
In-Reply-To: <409534@nixpkgs.nixlore.dev>
References: <409534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409534#issuecomment-2920085590
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my workaround (I use commit that was before this merge)

```
inputs.nixpkgs-old.url = "github:NixOS/nixpkgs/af3da081316501d9744dbb4d988fafcdda2bf6cb";

        ({ config, pkgs, ... }: {
          nixpkgs.overlays = [
            (final: prev: {
              # Импортируем только xrdp из старого nixpkgs
              xrdp = (import inputs.nixpkgs-old {
                system = "x86_64-linux";
                config.allowUnfree = true;
              }).xrdp;
            })
          ];

          services.xrdp = {
            enable = true;
            package = pkgs.xrdp;  # Теперь это старая версия
            defaultWindowManager = "startplasma-x11";
            openFirewall = true;
            audio.enable = true;
          };
        })
```
