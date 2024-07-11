From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Thu, 11 Jul 2024 06:59:18 +0000
Message-ID: <324693.rc1673506976@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1673506976
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.18/4.18.nix b/pkgs/applications/virtualization/xen/4.18/4.18.nix
> @@ -0,0 +1,192 @@
> [...]
> +        };
> +        buildInputs = qemuDeps;
> +        postPatch = ''
> +          substituteInPlace xen-hooks.mak \
> +            --replace-fail /usr/include/pci ${pciutils}/include/pci
> +        '';
> +        meta.description = "Xen's fork of upstream QEMU that uses the traditional device model";
> +      };

It would be neither feasible, nor a good idea, nor in the scope of this PR.

1. `qemu-xen` isn't a collection of patches that can be used to patch vanilla QEMU. The trees have simply deviated too much, and Xen also pins their QEMU to specific versions in order to ensure compatibility with the hypervisor. `qemu-xen-traditional`, due to its age, is even more esoteric, as it's technically a really, really old version of QEMU that Xen still maintains to this day. (Though it is slowly being deprecated) Besides all that, `qemu-xen` isn't a package at all; it's just a build dependency. You can't find `qemu-xen-traditional` in the package search, as it isn't used for anything except for a full Xen build.

2. `qemu_xen`, with an underscore, already exists, and is what people who do not want a full Xen build should be using. It is comprised of vanilla QEMU, using QEMU's own Xen support. You may have noticed the `withInternal<Component>` flags on the top of the `4.18.nix` file. Disabling the `withInternalQEMU` and `withInternalTraditionalQEMU` flags builds the hypervisor without the built-in QEMU, allowing it to reuse nixpkgs packages, such as `qemu_xen`.
To use this version of QEMU and a slimmed-down Xen, you'd need the following options: (once #324911 is merged)
```nix
{
  virtualisation.xen = {
    package = pkgs.xen-slim;
    qemu.package = pkgs.qemu_xen;
  };
}
```
