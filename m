From: "jl1990" <jl1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Thu, 20 Jun 2024 17:00:05 +0000
Message-ID: <293857.c2181149529@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2181149529
X-GitHub-Login: jl1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

First of all thank you all for the help.

I tried the proposed solution, but It doesn't work for me even after including your suggested changes.

I have this config:
```
  hardware.nvidia-container-toolkit.enable = true;
  hardware.nvidia-container-toolkit.mount-nvidia-executables = false;
  virtualisation = {
    docker = {
      enable = true;
      package = pkgs.docker_25;
      enableOnBoot = true;
      extraOptions = "--default-runtime=nvidia";
      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };
  };
```

When I try to run an nvidia docker with the following command:

```
docker run --runtime=nvidia \
--gpus all --rm \
...
```

If I have package nvidia-container-toolkit installed I get:

`No help topic for 'run'`

and If I don't have it installed I get:

```
docker: Error response from daemon: unknown or invalid runtime name: nvidia.
See 'docker run --help'.
```

The problem seems to be that when you install nvidia-container-toolkit, those additional binaries overwrite the docker command as the original post mentioned...
