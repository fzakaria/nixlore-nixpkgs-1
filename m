From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 12:49:12 +0000
Message-ID: <330917.rc1696907138@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1696823924@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1696823924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1696907138
X-GitHub-Login: drakon64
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

`isCachy` is redundant, so that can be removed.

`isCachyMain` is needed to prevent some out-of-tree modules being built that are included in the CachyOS patches.
