From: "andyhhp" <andyhhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 12:17:39 +0000
Message-ID: <324693.rc1685725866@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685725866
X-GitHub-Login: andyhhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.18/4.18.nix b/pkgs/applications/virtualization/xen/4.18/4.18.nix
> @@ -0,0 +1,194 @@
> [...]
> +        postPatch = ''
> +          substituteInPlace scripts/tracetool.py \
> +            --replace-fail "/usr/bin/env python" "${python311}/bin/python"
> +        '';
> +        meta.description = "Xen's fork of upstream QEMU";
> +      };
> +    }
> +    // lib.attrsets.optionalAttrs withInternalTraditionalQEMU {

Unless you have a very important need to keep qemu-traditional, don't (and the "4.15 broken" starting point strongly suggests not).

It is explicitly unsupported in this this usecase
