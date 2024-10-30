From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: change tests to attrset
Date: Wed, 30 Oct 2024 09:28:58 +0000
Message-ID: <350008.rc1822206492@nixpkgs.nixlore.dev>
In-Reply-To: <350008.patch.6034f6087ec8@nixpkgs.nixlore.dev>
References: <350008@nixpkgs.nixlore.dev> <350008.patch.6034f6087ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350008#discussion_r1822206492
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -71,7 +71,7 @@ lib.makeOverridable ({ # The kernel source tarball.
>  , autoModules ? stdenv.hostPlatform.linux-kernel.autoModules
>  , preferBuiltin ? stdenv.hostPlatform.linux-kernel.preferBuiltin or false
>  , kernelArch ? stdenv.hostPlatform.linuxArch
> -, kernelTests ? []
> +, kernelTests ? {}

This is technically an API break, can we maybe handle both cases for a bit?
