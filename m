From: "andyhhp" <andyhhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:39:51 +0000
Message-ID: <324693.rc1685816577@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685816577
X-GitHub-Login: andyhhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -1,265 +1,376 @@
> [...]
> -
> -  postPatch = ''
> -    ### Hacks
> +    hardeningDisable = [
> +      "stackprotector"
> +      "fortify"
> +      "pic"
> +    ];

Xen is weird, by virtue of being a monorepo in the past.

Xen (the random userspace tools) should use the system default hardening settings and be ok with them.  Any bugs here please report upstream and we'll fix them.

Xen (the hypervisor) uses its own settings and you can't really control them from the outside.  However, there is a mixup right now with CFLAGS and LDFLAGS, so the best option is to build tools first, then unset CFLAGS/LDFLAGS and then build Xen.
