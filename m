From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Sat, 22 Jun 2024 13:55:14 +0000
Message-ID: <293857.c2184044387@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2184044387
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, during 24 upgrade I removed something that's still needed for the kernel to load the modules:
```
services.xserver.videoDrivers = ["nvidia"];
hardware.nvidia.nvidiaPersistenced = false;
```

`nvidia-smi` sees GPUs on the host and for `sudo docker run` ,  despite:
```
  virtualisation = {
    docker = {
      enable = true;
      # https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2177935545
      package = pkgs.docker_25;
      enableOnBoot = true;
      rootless = {
        enable = true;
        setSocketVariable = true;
      };
...
```
