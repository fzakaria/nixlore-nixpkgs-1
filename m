From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sat, 06 Jul 2024 11:14:25 +0000
Message-ID: <324693.rc1667350660@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1667350660
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.18/4.18.nix b/pkgs/applications/virtualization/xen/4.18/4.18.nix
> @@ -0,0 +1,194 @@
> [...]
> +          hash = "sha256-BX+LXfNzwdUMALwwI1ZDW12dJ357oynjnrboLHREDGQ=";
> +        };
> +        buildInputs = qemuDeps;
> +        postPatch = ''
> +          substituteInPlace scripts/tracetool.py \
> +            --replace-fail "/usr/bin/env python" "${python3}/bin/python"
> +        '';
> +        meta.description = "Xen's fork of upstream QEMU";

Currently Xen (and its related components) only build on x86_64-linux, as we use a custom build of binutils to enable EFI building on i386pep. This has been the case since radhus' update to 4.15 (though the Makefile patches were broken even then), but Xen on nixpkgs has been x86-only since it was introduced.
I hope to eventually expand the build to aarch64 to also allow for Xen dom0less and (eventually) Hyperlaunch support, but for now, I wouldn't emulate or build this to any other platform.
