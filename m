From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 18:26:16 +0000
Message-ID: <324693.rc1685790624@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685790624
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

> I'd recommend removing qemu-trad entirely. This particular use of it is explicitly unsupported now.

Removed.
