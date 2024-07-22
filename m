From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Mon, 22 Jul 2024 21:39:00 +0000
Message-ID: <328972.c2243859966@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2243859966
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm okay, thanks for trying. I think it would probably be a safe bet to revert my PR then. In the meantime you could probably use a workaround like

```nix
hardware.nvidia.modesetting = false;
boot.kernelParams = [ "nvidia-drm.modeset=1" ];
```

to get the old behavior. Not sure if there's anything that makes decisions based on `hardware.nvidia.modesetting` though.
