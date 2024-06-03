From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bCacheFS as root that worked (and continues to work) on 23.11 fails on 24.05
Date: Mon, 03 Jun 2024 05:14:03 +0000
Message-ID: <316396.c2144296862@nixpkgs.nixlore.dev>
In-Reply-To: <316396@nixpkgs.nixlore.dev>
References: <316396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316396#issuecomment-2144296862
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the disk version update from 1.3 to 1.7 has been completed successfully. That's why it required fsck and took long time to boot the first time.

I would recommend changing the hardware-configuration.nix [like this](https://github.com/JohnRTitor/nix-conf/commit/70df9aa2825839c9c6af0411af859152d9fa6979). That should fix the error reading supeblock bug. 

In addition, see if you can reproduce the boot errors with the latest bcachefs-tools from the repository itself. Should be pretty easy if you are using a flake based setup.

First add it to your flake inputs.
```nix
    bcachefs-tools.url = "github:koverstreet/bcachefs-tools";
```

Set up an overlay in configuration.nix: 
```nix
  nixpkgs.overlays = [
    (final: prev: {
      bcachefs-tools = inputs.bcachefs-tools.packages.${pkgs.system}.bcachefs-tools;
    })
  ];
```
