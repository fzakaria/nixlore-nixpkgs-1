From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 17:58:46 +0000
Message-ID: <334340.c2286816716@nixpkgs.nixlore.dev>
In-Reply-To: <334340@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#issuecomment-2286816716
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I think all `_open` drivers include `nvidia-uvm.ko`, I expect this shouldn't break anything, let's test by merging...

```
❯ for output in nixpkgs#linuxPackages.nvidia_x11_{stable,beta,production,vulkan_beta}_open ; do nix build "$output" --print-out-paths | xargs fd nvidia-uvm.ko | xargs echo "$output: " ; done
nixpkgs#linuxPackages.nvidia_x11_stable_open:  /nix/store/xk80mwj7j1s7hnzfkmvb8dhrb9qh2q9z-nvidia-open-6.6.36-550.90.07/lib/modules/6.6.36/kernel/drivers/video/nvidia-uvm.ko.xz
nixpkgs#linuxPackages.nvidia_x11_beta_open:  /nix/store/ys12jr6nf6qqvzm1kf34hg283zwnm53z-nvidia-open-6.6.36-555.52.04/lib/modules/6.6.36/kernel/drivers/video/nvidia-uvm.ko.xz
nixpkgs#linuxPackages.nvidia_x11_production_open:  /nix/store/xk80mwj7j1s7hnzfkmvb8dhrb9qh2q9z-nvidia-open-6.6.36-550.90.07/lib/modules/6.6.36/kernel/drivers/video/nvidia-uvm.ko.xz
nixpkgs#linuxPackages.nvidia_x11_vulkan_beta_open:  /nix/store/svwc2556xjiy901la7gy65568b0aqzg9-nvidia-open-6.6.36-550.40.63/lib/modules/6.6.36/kernel/drivers/video/nvidia-uvm.ko.xz
```
