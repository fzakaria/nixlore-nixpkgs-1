From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 28 Jul 2024 10:33:10 +0000
Message-ID: <322400.c2254466978@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2254466978
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following 3 settings are somehow broken, or the error/warning messages are broken, I get the following:

- hardware.nvidia-container-toolkit.enable
- virtualisation.containers.cdi.dynamic.nvidia.enable
- virtualisation.docker.enableNvidia


```
 - trace: warning: The option
   `virtualisation.containers.cdi.dynamic.nvidia.enable' defined in
   `/nix/store/05mr6xlxl0zxpvpbryjz4vi5m241njd0-source/newnixsetup/machines/hq/configuration.nix'
   has been renamed to `hardware.nvidia-container-toolkit.enable'.
 - trace: warning: You have set virtualisation.docker.enableNvidia. This option is
   deprecated, please set virtualisation.containers.cdi.dynamic.nvidia.enable
   instead.
```
 - These two errors come together which means only setting `hardware.nvidia-container-toolkit.enable` should solve everything, but it does not so we need to keep using deprecated settings(which also has other issues and i am not yet able to get everything working perfectly) but now we get these warnings.
 - something seems broken.



The problems:

If I just set `hardware.nvidia-container-toolkit.enable`, I get `could not select device driver "" with capabilities: [[gpu]].`: https://github.com/NVIDIA/nvidia-docker/issues/1034 which points to `	nvidia-container-toolkit` not installing the toolkit correctly plus I cannot access nvidia-ctk on my PATH.


NOTE: I am on 24.05 on which some folks have reported issues: 
https://discourse.nixos.org/t/nvidia-container-runtime-exit-status-125-unknown/48306/3
