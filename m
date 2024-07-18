From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Thu, 18 Jul 2024 17:24:02 +0000
Message-ID: <302059.c2237122835@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2237122835
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #324921

This also fixed the issue for me. I tested it with the latest kernel of nixpkgs (63143ac2c9186be6d9da6035fa22620018c85932) and the following kernel parameters are set automatically:

```
nix-repl> outputs.nixosConfigurations.main.config.boot.kernelParams
[ "loglevel=4" "nvidia-drm.modeset=1" "nvidia-drm.fbdev=1" "nvidia.NVreg_OpenRmEnableUnsupportedGpus=1" ]
```

I close this issue as completed then
