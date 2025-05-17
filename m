From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sat, 17 May 2025 04:19:07 +0000
Message-ID: <406184.rc2093893358@nixpkgs.nixlore.dev>
In-Reply-To: <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2093893358
X-GitHub-Login: ElvishJerricco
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

I don't think we need to document what VFS options do.
