From: "stuzenz" <stuzenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama 0.3.1 option for cuda no longer seems to be invoking the GPU
Date: Thu, 08 Aug 2024 01:12:03 +0000
Message-ID: <333123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333123
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I note the suspected bug (probably upstream) - thank you for all the hard work in maintaining what seems to be a complex derivation pkg.

### Describe the bug
Although ollama 0.28 and some previous versions supported the following option for cuda (it had worked without the package declared in the options below). As of the very recently merged 0.3.1 cuda/GPU no longer seems to be invoked when using ollama
```nix
  services.ollama = {
    # package = pkgs-stable.ollama-cuda;
    # package = pkgs.ollama-cuda;
    enable = true;
    openFirewall = true;
    host = "0.0.0.0";
    port = 11434;
    models = "/var/lib/ollama/models"; 
    acceleration = "cuda";
  };
```
I have checked and the GPU is working correctly with other projects that use the cuda library with the same nvidia GPU (RTX3090) - and it seems to be working fine

For my own troubleshooting, I have also tried to change the above config to the following. I still have the same result though.
```nix
services.ollama = {
    # package = pkgs-stable.ollama-cuda;
    # package = pkgs.ollama-cuda;
    enable = true;
    openFirewall = true;
    host = "0.0.0.0";
    port = 11434;
    models = "/var/lib/ollama/models"; 
    acceleration = "cuda";
    environmentVariables = {
      CUDA_VISIBLE_DEVICES = "0";
      LD_LIBRARY_PATH = "${pkgs.cudaPackages.cudatoolkit}/lib:${pkgs.cudaPackages.cudatoolkit}/lib64";
    };
  };
```
Happy to provide logs if there are some I can glean from the system that would be useful. It might be best for someone to check if they can reproduce what I think is a bug first though.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the above options to declare the set up for ollama with an nvidia GPU
2. Assuming I am not providing a false positive on this being an ollama issue - that should be enough to confirm something has broken.

### Expected behavior
The GPU should be invoked with memory loaded and it should be visible in nvtop

### Screenshots
![Screenshot from 2024-08-08 11-37-21](https://github.com/user-attachments/assets/8b2f6066-6c88-4ab9-9acb-4f22fae47980)

### Additional context

Nothing comes to mind - other than thank you for your contributions; and apologies if this is a false positive and not reproducible.

### Notify maintainers

@abysssol
@dit7ya

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240723_fb450de2`
 - nixpkgs: `/nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source`

# note, I have the same issue with a later 9.9 version of the linux kernel as well
# this one to be explicit (currently commented out of my config)  # boot.kernelPackages = pkgs.linuxPackages_xanmod_latest;

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333123
