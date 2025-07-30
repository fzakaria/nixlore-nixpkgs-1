From: "BeatScherrer" <BeatScherrer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Wed, 30 Jul 2025 12:14:51 +0000
Message-ID: <412324.c3136026368@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3136026368
X-GitHub-Login: BeatScherrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@BeatScherrer](https://github.com/BeatScherrer)
>
> ```
> $ distrobox create -n arch -i archlinux:latest --additional-flags "--device nvidia.com/gpu=all" --init && distrobox enter arch
> /bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
> /bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
> ```
>
> This is because you are missing `-e LD_LIBRARY_PATH=/lib64:/lib`. Check carefully [#338511 (comment)](https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2341470310).
>
> It's sometimes even needed to run `/lib64/ld-linux-x86-64.so.2 <your-program>` depending on the container image that you are starting, and if there are libc incompatibilities with the host libc.

Yes I added the env var in the next code block. The ubuntu container though does not require the env var, so I guess that's arch specific anyway. I just added it for completeness.

what's interesting though is that the ubuntu container with `--init` works whereas without the init flag I cannot log into the container.

EDIT:
Since I was able to log into a ubuntu container I tried to mount the nix store to have all my home manager files etc. available. Which caused the symlink error again:
```
$ distrobox create -i ubuntu:latest --name test --additional-flags "--device=nvidia.com/gpu=all" --init --volume /nix:/nix && distrobox enter test
Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-07-30T14:21:56+02:00" level=info msg="Symlinking /var/lib/docker/overlay2/bfd05e9e8b6cfead294ad0e7d2cb883871c77ff3167dc81dac7952fed1234318/merged/nix/store/hzkybjy0817f2zz7rympnjgfqzibmdh3-nvidia-x11-570.172.08-6.15.8/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-07-30T14:21:56+02:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/hzkybjy0817f2zz7rympnjgfqzibmdh3-nvidia-x11-570.172.08-6.15.8/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/bfd05e9e8b6cfead294ad0e7d2cb883871c77ff3167dc81dac7952fed1234318/merged/nix/store/hzkybjy0817f2zz7rympnjgfqzibmdh3-nvidia-x11-570.172.08-6.15.8/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: test
```
which explains the different behavior of nix distrobox vs vanilla distrobox.
relevant bits of the derivation:
```
  # https://github.com/89luca89/distrobox/issues/407
  postFixup = ''
    wrapProgram "$out/bin/distrobox-generate-entry" \
      --prefix PATH ":" ${lib.makeBinPath [ wget ]}

    mkdir -p $out/share/distrobox
    echo 'container_additional_volumes="/nix:/nix"' > $out/share/distrobox/distrobox.conf
  '';
```
