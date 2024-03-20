From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/singularity (apptainer): nvidia-smi mounted from the host is broken
Date: Wed, 20 Mar 2024 18:18:11 +0000
Message-ID: <297509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297509
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```nix
{
  programs.singularity.enable = true;
  programs.singularity.package = apptainer;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.opengl.enable = true;
}
```
```nix
{
  singularity-tools,
  glibc,
  coreutils,
}:

singularity-tools.buildImage {
  name = "demo";
  contents = [
    glibc.bin
    coreutils
  ];
}
```
```
❯ singularity exec --nv -B /dev -B /run/opengl-driver ./demo.sif sh
Singularity> nvidia-smi
sh: /usr/bin/nvidia-smi: cannot execute: required file not found

Singularity> ldd /usr/bin/nvidia-smi
        linux-vdso.so.1 (0x00007ffc435ef000)
        libpthread.so.0 => /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/libpthread.so.0 (0x00007f880fa0c000)
        libm.so.6 => /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/libm.so.6 (0x00007f880f92a000)
        libdl.so.2 => /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/libdl.so.2 (0x00007f880f925000)
        libc.so.6 => /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/libc.so.6 (0x00007f880f73a000)
        librt.so.1 => /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/librt.so.1 (0x00007f880f735000)
        /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/ld-linux-x86-64.so.2 => /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib64/ld-linux-x86-64.so.2 (0x00007f880fa13000)

Singularity> /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib64/ld-linux-x86-64.so.2 /usr/bin/nvidia-smi
Failed to initialize NVML: Insufficient Permissions
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Notify maintainers

@ShamrockLee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

`github:NixOS/nixpkgs/b06025f1533a1e07b6db3e75151caa155d1c7eb3`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297509
