From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 08:34:48 +0000
Message-ID: <324693.rc1686180849@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1686180849
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
> @@ -0,0 +1,113 @@
> [...]
> +      title,
> +      description,
> +      type ? "xsa",
> +      hash ? "",
> +      cve ? null,
> +    }:
> +    (fetchpatch {
> +      name = if (cve == null) then "XSA-" + id else builtins.concatStringsSep "+" cve;

Nit: Probably useful to unconditionally include the XSA here even when there are also CVE numbers attached.
