From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernel updates for 2024-10-22
Date: Tue, 22 Oct 2024 16:08:48 +0000
Message-ID: <350500.rc1811016880@nixpkgs.nixlore.dev>
In-Reply-To: <350500.patch.7f3092416aeb@nixpkgs.nixlore.dev>
References: <350500@nixpkgs.nixlore.dev> <350500.patch.7f3092416aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350500#discussion_r1811016880
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -60,4 +60,14 @@
> [...]
>    };
> +
> +  # Backport upstream fix for very annoying Tailscale issue
> +  # FIXME: remove when merged upstream
> +  netfilter-typo-fix = {
> +    name = "netfilter-typo-fix";
> +    patch = fetchpatch {
> +      url = "https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git/patch/?id=306ed1728e8438caed30332e1ab46b28c25fe3d8";

Do we know this branch doesn't get rebased? Otherwise would be better to fetch from lore.
