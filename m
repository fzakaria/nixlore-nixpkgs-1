From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Mon, 30 Sep 2024 21:48:54 +0000
Message-ID: <345192.rc1781788714@nixpkgs.nixlore.dev>
In-Reply-To: <345192.r2338640327@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.r2338640327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1781788714
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen_4_19/package.nix b/pkgs/by-name/xe/xen_4_19/package.nix
> @@ -55,4 +41,14 @@ callPackage (import ../generic/default.nix {
> [...]
> +    description = "Standard";
> +    longDescription = ''
> +      Standard version of the Xen Project Hypervisor. Uses forks of QEMU, SeaBIOS,
> +      OVMF and iPXE provided by the Xen Project. This provides the vanilla Xen
> +      experience, but wastes space and build time. A typical NixOS setup that runs
> +      lots of VMs will usually need to build two different versions of QEMU when using
> +      this Xen derivation (one fork and upstream).
> +    '';

Why does this need to be duplicated with the builder?
