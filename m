From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sat, 06 Jul 2024 12:19:34 +0000
Message-ID: <324693.rc1667358851@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1667358851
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

You probably don't want to build anything that requires virtualisation in dom0 itself `[1]`, as Xen's QEMU (or `pkgs.qemu` built with `xenSupport` enabled, a.k.a `pkgs.qemu_xen`) does not act like vanilla QEMU. domUs should be fine though, as this QEMU runs mostly on dom0, and Xen does the heavy lifting.

`[1]:` You probably don't want to do anything at all in dom0.
