From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen: documentation and build fixes
Date: Mon, 05 Aug 2024 22:22:00 +0000
Message-ID: <331867.rc1704683879@nixpkgs.nixlore.dev>
In-Reply-To: <331867.rc1704662560@nixpkgs.nixlore.dev>
References: <331867@nixpkgs.nixlore.dev> <331867.rc1704662560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331867#discussion_r1704683879
X-GitHub-Login: SigmaSquadron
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

There's an extra pair of parenthesis, to only add `lib.strings.optionalString latest " or qemu_xen" + ".\n"` if `withInternalQEMU` is false.

Currently, the first stanza for `xen` (which has a built-in QEMU) ends like this:

> ...when using this Xen derivation (one fork and upstream). or `qemu_xen`.

When it should end like this:

> ...when using this Xen derivation (one fork and upstream).

The `xen-slim` package should end like this: 

> ...than the default derivation.
> 
> Use with `qemu_xen_4_19` or `qemu_xen`.

And finally, a non-latest `xen-slim` should end like this:

> ...than the default derivation.
> 
> Use with `qemu_xen_4_18`.
