From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen: documentation and build fixes
Date: Mon, 05 Aug 2024 21:47:41 +0000
Message-ID: <331867.rc1704662560@nixpkgs.nixlore.dev>
In-Reply-To: <331867.patch.13b41a1ed13a@nixpkgs.nixlore.dev>
References: <331867@nixpkgs.nixlore.dev> <331867.patch.13b41a1ed13a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331867#discussion_r1704662560
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -629,11 +629,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        # Starts with the longDescription from ./packages.nix.
>        (packageDefinition.meta.longDescription or "")
> -      +
> -        lib.strings.optionalString (!withInternalQEMU)
> -          "\nUse with `qemu_xen_${lib.stringAsChars (x: if x == "." then "_" else x) branch}`"
> -      + lib.strings.optionalString latest "or `qemu_xen`"
> -      + "."
> +      + lib.strings.optionalString (!withInternalQEMU) (

This seems to not change anything except formatting? Or am I misreading?
