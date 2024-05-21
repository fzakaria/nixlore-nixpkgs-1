From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Tue, 21 May 2024 07:38:16 +0000
Message-ID: <312811.rc1607794185@nixpkgs.nixlore.dev>
In-Reply-To: <312811.patch.e8c66dc41dd9@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.patch.e8c66dc41dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1607794185
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -45,13 +45,23 @@ let
>        "OUTPUTDIR=." # src/libXNVCtrl
>      ];
>  
> +    patches = [
> +      # Patch the Makefile to also produce a shared library.
> +      (if lib.versionOlder nvidia_x11.settingsVersion "400" then ./libxnvctrl-build-shared-3xx.patch
> +      else (fetchpatch {
> +        url = "https://github.com/NVIDIA/nvidia-settings/pull/105/commits/0ddfd1d4f871846ff79de6630ddf9f09e9acaf39.patch";

- Iirc the `pull/xxxx/commits/yyyy` URL may get invalidated after force-pushing or even rebase-merging (I may be wrong)
- The `fetchpatch` now has an updated `all` rule, but the 3xx patch doesn't and the new commit omits `makeTargets`
