From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable Virtualbox guest modules
Date: Thu, 03 Jul 2025 18:24:28 +0000
Message-ID: <421925.rc2183480350@nixpkgs.nixlore.dev>
In-Reply-To: <421925.patch.78c1d0ba4ed1@nixpkgs.nixlore.dev>
References: <421925@nixpkgs.nixlore.dev> <421925.patch.78c1d0ba4ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421925#discussion_r2183480350
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -951,8 +951,9 @@ let
>        # VirtualBox guest drivers in the kernel conflict with the ones in the
>        # official additions package and prevent the vboxsf module from loading,
>        # so disable them for now.
> -      VBOXGUEST = option no;
> -      DRM_VBOXVIDEO = option no;
> +      VBOXGUEST = option yes;
> +      DRM_VBOXVIDEO = option yes;
> +      VBOXSF_FS = option yes;

These should just be removed. They will automatically build as modules. We certainly don’t want to build them into the kernel like this does.
