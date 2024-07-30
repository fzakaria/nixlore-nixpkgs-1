From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 12:58:39 +0000
Message-ID: <330917.rc1696920814@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1696823924@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1696823924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1696920814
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

However, looking at https://github.com/NixOS/nixpkgs/blob/e4f73cb480338f34daded86d31f72464eb71c552/pkgs/os-specific/linux/sysdig/default.nix#L192-L193 it seems there's some precedent for using the `isSomeKernel` variables to mark packages as broken for at least one package.
