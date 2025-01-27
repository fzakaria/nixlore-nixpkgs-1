From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.nvidia-container-toolkit: isn't working as expected for Docker GPU passthrough
Date: Mon, 27 Jan 2025 16:16:23 +0000
Message-ID: <377323.c2616197502@nixpkgs.nixlore.dev>
In-Reply-To: <377323@nixpkgs.nixlore.dev>
References: <377323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377323#issuecomment-2616197502
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @ereslibre,

Thank you for the follow-up! Restarting the user daemon seems to have solved the issue:
```
% systemctl --user restart docker  
% docker run --device=nvidia.com/gpu=all --rm -it nvidia/cuda:12.6.3-base-ubuntu24.04 bash  
root@71cb4d8958c0:/# ls /dev/nvidia*  
/dev/nvidia-modeset  /dev/nvidia-uvm-tools  /dev/nvidiactl  
/dev/nvidia-uvm      /dev/nvidia0  
```
Let me know if there’s anything else you'd like me to test. Thanks again for your help!
