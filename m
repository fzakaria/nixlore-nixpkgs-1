From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Wed, 30 Jul 2025 12:11:43 +0000
Message-ID: <412324.c3136015543@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3136015543
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BeatScherrer
```
$ distrobox create -n arch -i archlinux:latest --additional-flags "--device nvidia.com/gpu=all" --init && distrobox enter arch
/bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
/bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
```
This is because you are missing `-e LD_LIBRARY_PATH=/lib64:/lib`. Check carefully https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2341470310.

It's sometimes even needed to run `/lib64/ld-linux-x86-64.so.2 <your-program>` depending on the container image that you are starting, and if there are libc incompatibilities with the host libc.
