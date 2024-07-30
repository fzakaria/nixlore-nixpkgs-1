From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 13:31:02 +0000
Message-ID: <330917.rc1696970969@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1696823924@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1696823924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1696970969
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -63,9 +63,11 @@ lib.makeOverridable ({ # The kernel source tarball.
> [...]
> -, isZen      ? false
> -, isLibre    ? false
> -, isHardened ? false
> +, isZen       ? false
> +, isLibre     ? false
> +, isHardened  ? false
> +, isCachy     ? false
> +, isCachyMain ? false

Yes. Kernel modules won't be broken because they're building against ""cachyos-lts"". It will be either because of the Cachy's patches, or because of the ""majorMinor"" being unsupported.

EDIT: But maintenance of the kernel modules is one of the worst in the entire Nixpkgs. Nobody bumps them regularly, patches them or marks specific kernel versions are broken. One third of them are broken with 6.10, if you look at Hydra logs you'll see…
