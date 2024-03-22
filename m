From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel: fix builds for linux_lqx and linux_{4_19,5_4}_hardened
Date: Fri, 22 Mar 2024 13:56:05 +0000
Message-ID: <298049.rc1535627690@nixpkgs.nixlore.dev>
In-Reply-To: <298049.patch.c41df327432a@nixpkgs.nixlore.dev>
References: <298049@nixpkgs.nixlore.dev> <298049.patch.c41df327432a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298049#discussion_r1535627690
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -68,6 +68,10 @@ lib.makeOverridable ({ # The kernel source tarball.
>  , preferBuiltin ? stdenv.hostPlatform.linux-kernel.preferBuiltin or false
>  , kernelArch ? stdenv.hostPlatform.linuxArch
>  , kernelTests ? []
> +
> +, stdenv ? args'.stdenv

Do we really want to have this complexity just for ancient hardened kernels? Can we drop them?
