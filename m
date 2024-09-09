From: "ironicbadger" <ironicbadger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Mon, 09 Sep 2024 21:38:58 +0000
Message-ID: <322400.c2339201439@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2339201439
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm I had to enable xserver with nvidia and reboot to get this going. 

The compose CDI driver snippet was immensely helpful. Thank you for sharing that. 

I believe the minimum viable config to be this:

```
# configuration.nix

  virtualisation = {
    docker = {
      enable = true;
      package = pkgs.docker_25;
      enableNvidia = true;
    };
  };

  hardware.nvidia.modesetting.enable = true;
  hardware.nvidia.nvidiaSettings = true;
  hardware.nvidia.powerManagement.enable = true;
  hardware.nvidia-container-toolkit.enable = true;

  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
  };
```

And here's a working compose snippet for ollama with an A4000

```
---
services:
  ollama:
    image: ollama/ollama
    container_name: ollama
    volumes:
      - /appdata/apps/ollama:/root/.ollama
    ports:
      - 11434:11434
    deploy:
      resources:
        reservations:
          devices:
            - driver: cdi
              device_ids:
                - nvidia.com/gpu=all
    restart: unless-stopped
```
