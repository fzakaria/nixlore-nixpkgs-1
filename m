From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sat, 17 May 2025 07:04:39 +0000
Message-ID: <406184.rc2094005561@nixpkgs.nixlore.dev>
In-Reply-To: <406184.rc2093893358@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.rc2093893358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2094005561
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -51,14 +61,25 @@ in
> [...]
> +
> +          `ro` enforces immutability of the Nix store.
> +
> +          `nosuid` enforces no suid binaries of the Nix store get executed.
> +          The Nix store should already not contain any suid binaries at any point.
> +
> +          `nodev` enforces no device mappers in the Nix store are valid.
> +          The Nix store should already not contain device mappers at any point.

I intended to document why the defaults are there and why the defaults shouldn't break anything. Especially with `readOnlyNixStore` option removed, it might make sense to be a bit more verbose about it. But it didn't need to be *that* verbose, i shortened it significantly.
