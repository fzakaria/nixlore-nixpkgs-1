From: "CUexter" <CUexter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Thu, 15 May 2025 06:33:45 +0000
Message-ID: <353059.c2882717596@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2882717596
X-GitHub-Login: CUexter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre im afraid that since virtualisation.docker.enableNvidia=true is deprecated, opening an issue will be ignored
so here are the configurations:
```nix
{
  hardware.nvidia-container-toolkit.enable = true;
  virtualisation.docker.daemon.settings.features.cdi = true;

  # Dont disable until the problem with cdi (on reboot) is fixed
  virtualisation.docker.enableNvidia = true;
  environment.systemPackages = with pkgs; [
    nvidia-container-toolkit
  ];
} 
```
relevant docker compose file:
```
services:
  openwebui:
    image: ghcr.io/open-webui/open-webui:cuda
    environment:
      - NVIDIA_VISIBLE_DEVICES=all
    volumes:
      - open-webui:/app/backend/data
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: all
              capabilities: [gpu]


volumes:
  open-webui:
```
