From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 01:07:47 +0000
Message-ID: <264877.c1820053216@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820053216
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It was at the time this PR was authored, perhaps something has changed in master since then.
> 
> Closure size does not seem to have changed by a lot in a while: https://hydra.nixos.org/job/nixpkgs/trunk/pipewire.x86_64-linux#tabs-charts
> 
> But either way I guess the ffado change is unnecessary here now regardless then?

It is still present on master.
```
> nix-store -q --requisites /nix/store/vdpw7qqpsjzmipzzpl61vs73ar1fnw1a-qtwebengine-6.6.0.drv | grep PyQt
  2001:/nix/store/226a6whr7bdkiwb59rbgz51ffgfd4617-PyQt5-5.15.9.tar.gz.drv
  2172:/nix/store/6djai5n62hbmily18az5ljawb1ns7aim-PyQt-builder-1.15.2.tar.gz.drv
  2182:/nix/store/7z053jggg6p7bmp8p6b6jlvrimpfmai3-PyQt5_sip-12.11.0.tar.gz.drv
  2184:/nix/store/ai41nxyc9m1l44x94378c2dw6hvq2d33-python3.11-PyQt5-5.15.9.drv
```

`nix why-depends` wanted to build qtwebengine, so I used legacy commands to get an answer faster.
