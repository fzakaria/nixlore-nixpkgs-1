From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 14:37:58 +0000
Message-ID: <362481.rc1874846270@nixpkgs.nixlore.dev>
In-Reply-To: <362481.patch.b6dbf6deed81@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev> <362481.patch.b6dbf6deed81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#discussion_r1874846270
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -354,7 +354,16 @@ in
> [...]
> +    ] ++ lib.map (fs: {
> +      assertion = fs.label != null -> fs.device == "/dev/disk/by-label/${fs.label}";
> +      message = ''
> +        The filesystem with mount point ${fs.mountPoint} has its label and device set to inconsistent values:
> +          label: ${toString fs.label}
> +          device: ${toString fs.device}
> +        'filesystems.<name>.label' takes priority over device. To resolve this warning, either remove one of
> +        the options, or give 'filesystems.<name>.device' a higher priority, e.g. with mkForce.

It's the other way around, device takes priority over the label, since we assign the device based on the label using `mkDefault`. But it doesn't really matter in the end, since the eval will fail due to the assertion anyway.

To fix the assertion failing, you should either unset (i.e. set to null) the label or the device. It's hard to give general instructions, since it depends on where the conflicting values are coming from exactly, but just using mkForce will probably not fix it.
