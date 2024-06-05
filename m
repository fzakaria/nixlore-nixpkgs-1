From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 05 Jun 2024 18:32:53 +0000
Message-ID: <310088.rc1628255710@nixpkgs.nixlore.dev>
In-Reply-To: <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.patch.389de87aed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1628255710
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxc/user-nic.diff b/pkgs/by-name/lx/lxc/user-nic.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/lxc/network.c
> ++++ b/src/lxc/network.c
> +@@ -2940,7 +2940,7 @@ int lxc_find_gateway_addresses(struct lxc_handler *handler)
> + 
> + #ifdef IN_LIBLXC
> + 
> +-#define LXC_USERNIC_PATH LIBEXECDIR "/lxc/lxc-user-nic"
> ++#define LXC_USERNIC_PATH "lxc-user-nic"

This also introduces potential side effects. Can this not be read from the `$out/libexec` ?
