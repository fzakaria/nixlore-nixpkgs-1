From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Fri, 15 Mar 2024 17:52:22 +0000
Message-ID: <264621.c2000160571@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-2000160571
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to have the most optimal setup for hardware acceleration with a recent Intel CPU then, is `intel-media-driver` the only package I should be adding to my open gl package list?

You actually just want `onevpl-intel-gpu` instead:

```nix
  hardware.opengl = {
    enable = true;
    extraPackages = with pkgs; [
      onevpl-intel-gpu
    ];
  };
```

and you want to override your ffmpeg to use vpl:
```nix
        ffmpeg-full = prev.ffmpeg-full.override {
          withVpl = true; withMfx = false;
        };
```

and that should be it, ~~just check that this pr is included in your nixpkgs too: #291559~~ since this is upstream now, that's covered :)
