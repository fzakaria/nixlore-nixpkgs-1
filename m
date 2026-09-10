From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Thu, 10 Sep 2026 11:40:17 +0000
Message-ID: <334180.c5618082417@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-5618082417
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm seeing the exact same race condition as @alexneargarder on latest unstable with both the 595.99.02 and 610.57.04 open modules:

bad boot
```
Sep 10 12:17:09.558212 systemd-modules-load[659]: Failed to insert module 'nvidia_uvm': Cannot allocate memory
Sep 10 12:17:09.658004 kernel: nvidia: loading out-of-tree module taints kernel.
Sep 10 12:17:09.781906 kernel: NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  610.57.04  Release Build
```

good boot
```
Sep 06 13:31:37.605041 kernel: NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  595.99.02  Release Build
Sep 06 13:31:37.715566 systemd-modules-load[656]: Inserted module 'nvidia_uvm'
```
