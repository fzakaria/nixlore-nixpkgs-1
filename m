From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 11:48:49 +0000
Message-ID: <354535.c2495960078@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495960078
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In addition, the disk creation functionality with `preVM` seems to break when `__structuredAttrs = true`.
> 
> I think that's because of this:
> 
> ```nix
>   createEmptyImage = {
>     # Disk image size in MiB
>     size,
>     # Name that will be written to ${destination}/nix-support/full-name
>     fullName,
>     # Where to write the image files, defaulting to $out
>     destination ? "$out"
>   }: ''
>     mkdir -p ${destination}
>     diskImage=${destination}/disk-image.qcow2
>     ${qemu}/bin/qemu-img create -f qcow2 $diskImage "${toString size}M"
> 
>     mkdir ${destination}/nix-support
>     echo "${fullName}" > ${destination}/nix-support/full-name
>   '';
> ```
> 
> This needs `$out` to be defined.
> 
> With my proposal in [#354535 (comment)](https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2480672427) we removed the `mkdir` line, but also the loading of attrs at the beginning of `vmRunCommand`, assuming that `$out` was not needed anymore. We failed to see that `eval "$preVM"` could do _anything_, including depending on `$out`.
> 
> So I guess we should add those lines back:
> 
> ```diff
>     vmRunCommand = qemuCommand: writeText "vm-run" ''
> +    if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
> +      source "$NIX_ATTRS_SH_FILE"
> +    fi
> +    source $stdenv/setup
> ```
> 
> WDYT?

If it is needed to make `preVM` work, adding them back is sensible.
