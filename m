From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Mon, 08 Sep 2025 11:30:01 +0000
Message-ID: <421088.c3265865541@nixpkgs.nixlore.dev>
In-Reply-To: <421088@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#issuecomment-3265865541
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre Sorry for the late response! ... NixCon

This one works for me as well:
`
❯ docker run --device=nvidia.com/gpu=all --rm nixos/nix /usr/bin/nvidia-smi -L
GPU 0: NVIDIA RTX A4000 (UUID: GPU-4dbac442-32b0-cdd9-7fef-a08f32ebb420)
`

My config is essentially this:

```
  ...
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];  
  hardware.nvidia.open = false;   
  
  hardware.nvidia-container-toolkit.enable = true;

  virtualisation.docker.enable = true;
  ...
```

Relevant users are in the docker group.
