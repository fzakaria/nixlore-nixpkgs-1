From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phantom display on Plasma 6.1 Wayland on Nvidia
Date: Tue, 25 Jun 2024 09:23:33 +0000
Message-ID: <321603.c2188410213@nixpkgs.nixlore.dev>
In-Reply-To: <321603@nixpkgs.nixlore.dev>
References: <321603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321603#issuecomment-2188410213
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fbdev should fix your phantom display issue then
```nix
   boot = {
      kernelParams = [
        # Nvidia framebuffer.
        "nvidia-drm.fbdev=1"
      ];
    };
```
