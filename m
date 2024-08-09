From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Fri, 09 Aug 2024 21:10:06 +0000
Message-ID: <322400.c2278761075@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2278761075
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre sorry, but I'm trying to setup linuxserver.io/jellyfin with support for nvidia but until now I got no success whatsoever.
According to the linuxserver [documentation](https://github.com/linuxserver/docker-jellyfin?tab=readme-ov-file#nvidia), one has to use `--runtime=nvidia`. Also according to the official jellyfin [docs](https://jellyfin.org/docs/general/administration/hardware-acceleration/nvidia/#configure-with-linux-virtualization), it's necessary to add a `deploy` section, though I'm not entirely sure if it's needed for the linuxserver.io image.
I'm using a docker compose so I have the following:

```yaml
  jellyfin:
    image: lscr.io/linuxserver/jellyfin:latest
    container_name: jellyfin
    restart: unless-stopped
    environment:
      - PUID=${PUID}
      - PGID=${PGID}
      - TZ=${TZ}
      - JELLYFIN_PublishedServerUrl=${JELLYFIN_URL} # optional
      - NVIDIA_VISIBLE_DEVICES=all
    runtime: nvidia
    deploy:
      resources:
        reservations:
          devices:
            - capabilities: ["gpu"]

```

I followed the nixos docs to enable nvidia driver

```nix
	hardware = {
		graphics.enable = true;
		nvidia-container-toolkit.enable = true;
		nvidia = {
			# Modesetting is required.
			modesetting.enable = true;
			powerManagement = {
				enable = false;
				finegrained = false;
			};
			open = false;
			nvidiaSettings = true;
			nvidiaPersistenced = true;
			package = config.boot.kernelPackages.nvidiaPackages.stable;
		};
	};

	services = {
		xserver = {
			enable = false;  # this is a headless machine
			videoDrivers = ["nvidia"];
		};
	};

        virtualisation.docker.package = pkgs.docker_25;
```

I'm running unstable `24.11.20240804.cb9a96f (Vicuna)`. 
`systemctl status nvidia-container-toolkit-cdi-generator.service` gives:

```
● nvidia-container-toolkit-cdi-generator.service - Container Device Interface (CDI) for Nvidia generator
     Loaded: loaded (/etc/systemd/system/nvidia-container-toolkit-cdi-generator.service; enabled; preset: enabled)
     Active: active (exited) since Fri 2024-08-09 17:26:18 -03; 37min ago
 Invocation: 3e560b7cf4444eff9b5fc1cac7e67136
   Main PID: 963 (code=exited, status=0/SUCCESS)
   Mem peak: 41.9M
        CPU: 138ms

Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=info msg="Selecting /nix/store/6ysl62ncf5gifwvdky69pzzkgxckhrcm-firmware/lib/firmware/nvidia/555>
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=warning msg="Could not locate nvidia-smi: pattern nvidia-smi not found"
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=warning msg="Could not locate nvidia-debugdump: pattern nvidia-debugdump not found"
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=warning msg="Could not locate nvidia-persistenced: pattern nvidia-persistenced not found"
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=warning msg="Could not locate nvidia-cuda-mps-control: pattern nvidia-cuda-mps-control not found"
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=warning msg="Could not locate nvidia-cuda-mps-server: pattern nvidia-cuda-mps-server not found"
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=warning msg="Could not locate nvidia/xorg/nvidia_drv.so: pattern nvidia/xorg/nvidia_drv.so not f>
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=warning msg="Could not locate nvidia/xorg/libglxserver_nvidia.so.555.58.02: pattern nvidia/xorg/>
Aug 09 17:26:17 coolermaster nvidia-cdi-generator[977]: time="2024-08-09T17:26:17-03:00" level=info msg="Generated CDI spec with version 0.5.0"
Aug 09 17:26:18 coolermaster systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.

``` 

If I run `docker run --rm --device=nvidia.com/gpu=all lscr.io/linuxserver/jellyfin nvidia-smi`, I do in fact get a running container with the `nvidia-smi` output correct. But each time I run `docker compose up jellyfin` I get `Error response from daemon: unknown or invalid runtime name: nvidia`. What am I missing here? How can I run `docker compose` and get the container with nvidia support?
