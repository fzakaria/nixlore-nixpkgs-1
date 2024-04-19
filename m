From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containers.cdi.dynamic.nvidia with docker_25 does not enable gpu use in containers
Date: Fri, 19 Apr 2024 13:51:43 +0000
Message-ID: <305312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305312
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot run nvidia compatable containers with docker 25 and virtualisation.containers.cdi.dynamic.nvidia.enable = true;

### Steps To Reproduce
Steps to reproduce the behavior:
Enable the following
```nix
 virtualisation.docker.package = pkgs.docker_25;                                                                                                                      
 virtualisation.containers.cdi.dynamic.nvidia.enable = true;

 nixpkgs.config.allowUnfree = true;                                                                                                                                   
 services.xserver.videoDrivers = ["nvidia"];                                                                                                                          
 hardware.opengl.enable = true;  
```

Run the following command:
```shell
sudo docker run --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
```

Result:

```shell
$ sudo docker run --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
[sudo] password for collin: 
docker: Error response from daemon: could not select device driver "cdi" with capabilities: [].
```

### Expected behavior
nvidia-smi prints gpu

If the same command above is run with podman, it correctly prints the GPU.

```nix
    virtualisation.podman.enable = true;                                                                                                                                 
    virtualisation.podman.dockerCompat = true;                                                                                                                           
    virtualisation.containers.cdi.dynamic.nvidia.enable = true;  
```

```shell
$ sudo docker run --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
✔ docker.io/library/ubuntu:latest
Trying to pull docker.io/library/ubuntu:latest...
Getting image source signatures
Copying blob 3c645031de29 done   | 
Copying config 7af9ba4f0a done   | 
Writing manifest to image destination
GPU 0: NVIDIA GeForce RTX 3090 (UUID: GPU-3f344b2c-09ed-da45-01f1-7a7ed22e6494)
```

### Additional context
My use case revolves around using this feature in docker compose:

https://docs.docker.com/compose/gpu-support/

I am running this GPU via PCIE passthrough on a libvirt qemu vm if that's relevant. 

### Notify maintainers
@SomeoneSerge 
@ereslibre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.27, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305312
