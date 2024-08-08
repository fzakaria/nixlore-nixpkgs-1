From: "stuzenz" <stuzenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama 0.3.1 option for cuda no longer seems to be invoking the GPU
Date: Thu, 08 Aug 2024 05:34:54 +0000
Message-ID: <333123.c2274988379@nixpkgs.nixlore.dev>
In-Reply-To: <333123@nixpkgs.nixlore.dev>
References: <333123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333123#issuecomment-2274988379
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be of interest I have looked further into this. Here are some logs from the following command after a fresh reboot and trying to use ollama (including a restart of the service).

[journalctl.log](https://github.com/user-attachments/files/16538091/journalctl.log)

```log
Aug 08 17:16:42 pve-nixos ollama[1319]: time=2024-08-08T17:16:42.350+12:00 level=INFO source=payload.go:44 msg="Dynamic LLM libraries [cpu cpu_avx cpu_avx2 cuda_v12]"
Aug 08 17:16:42 pve-nixos ollama[1319]: time=2024-08-08T17:16:42.350+12:00 level=INFO source=gpu.go:205 msg="looking for compatible GPUs"
Aug 08 17:16:42 pve-nixos ollama[1319]: time=2024-08-08T17:16:42.381+12:00 level=WARN source=gpu.go:558 msg="unknown error initializing cuda driver library" library=/nix/store/nx6d64w645j912islyl6nqdki84b76h8-nvidia-x11-555.58.02-6.6.44/lib/libcuda.so.555.58.02 error="cuda driver library init failure: 999"
Aug 08 17:16:42 pve-nixos ollama[1319]: time=2024-08-08T17:16:42.381+12:00 level=WARN source=gpu.go:559 msg="see https://github.com/ollama/ollama/blob/main/docs/troubleshooting.md for more information"
Aug 08 17:16:42 pve-nixos ollama[1319]: time=2024-08-08T17:16:42.394+12:00 level=INFO source=gpu.go:346 msg="no compatible GPUs were discovered"
Aug 08 17:16:42 pve-nixos ollama[1319]: time=2024-08-08T17:16:42.394+12:00 level=INFO source=types.go:105 msg="inference compute" id=0 library=cpu compute="" driver=0.0 name="" total="76.7 GiB" available="75.2 GiB"

```

Other notes on my environment. 
- NixOS is a VM sitting on a PVE hypervisor with GPU passthrough (everything seems fine with it)
- For cuda, I have the following in my configuration files (running on unstable pkgs)

```
  nix.settings = {
    substituters = [
      "https://cuda-maintainers.cachix.org"
    ];
    trusted-public-keys = [
      "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
    ];
  };
  
  hardware.nvidia = {

    modesetting.enable = true;
    powerManagement.enable = false;

    # Fine-grained power management. Turns off GPU when not in use.
    # Experimental and only works on modern Nvidia GPUs (Turing or newer).
    powerManagement.finegrained = false;

    # Use the NVidia open source kernel module (not to be confused with the
    # independent third-party "nouveau" open source driver).
    # Support is limited to the Turing and later architectures. Full list of
    # supported GPUs is at:
    # https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus
    # Only available from driver 515.43.04+
    # Do not disable this unless your GPU is unsupported or if you have a good reason to.
    open = true;

    # Enable the Nvidia settings menu,
    # accessible via `nvidia-settings`.
    nvidiaSettings = true;

    # Optionally, you may need to select the appropriate driver version for your specific GPU.
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  hardware.nvidia-container-toolkit.enable = true;
  
  environment.systemPackages = with pkgs; [
    cudaPackages.cudatoolkit
  ];
```
If it is not reproducible, it might just be something in my set up. I thought I would post to see if someone else has the issue.

Thanks!
