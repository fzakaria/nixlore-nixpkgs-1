From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Sun, 29 Oct 2023 18:23:09 +0000
Message-ID: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After setting up faster-whisper for my Home Assistant instance, I learned that my CPU (i5-6500) isn't quite as fast as I'd like for this, so I am now trying to test a GPU (NVIDIA Quadro M2000). My configuration for it is the following:
```nix
wyoming = {
  faster-whisper.servers.hasswhisper = {
    uri = "tcp://0.0.0.0:10300";
    language = "en";
    device = "cuda";
  };
};
```
I expected it to then run on my GPU using CUDA, but unless my GPU and CPU are continually equally performant, it is not working. (Also, no processes are shown in `nvidia-smi`)


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NVIDIA GPU, and then configure it accordingly in configuration.nix, add `cudatoolkit`, `cudaPackages.cudnn`, `cudaPackages.libcublas`, and `linuxPackages.nvidia_x11` to `enviroment.systemPackages`
2. Enable faster-whisper in configuration, configure it to work with device = "cuda"
3. Expect for STT to be faster, instead same speed

### Expected behavior
I'm not totally sure what to expect because this is my first time using this, but I expected a Python3 process to appear in `nvidia-smi` and for my STT to be quicker.

### Additional context
My `hardware.nvidia` config is the following:
```nix
    hardware.nvidia = {
      modesetting.enable = true;

      powerManagement.enable = false;

      powerManagement.finegrained = false;

      open = false;

      nvidiaSettings = true;

      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
```
The following (seemingly) NVIDIA related items are at /dev/
![image](https://github.com/NixOS/nixpkgs/assets/70345789/a1ee0e95-5884-4856-a914-5d4ac4b3b469)
![image](https://github.com/NixOS/nixpkgs/assets/70345789/b6adac28-8288-4c48-abdf-0fa79701eb94)

`nvidia-smi` works, but I am not totally sure that my CUDA is configured correctly, for all I know possibly CUDA isn't configured properly, but I think I have everything correct.

### Notify maintainers

@mweinelt 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231016.ca012a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/4smdp3v5a9bcg1hpdhl2hs70rq385ykq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264209
