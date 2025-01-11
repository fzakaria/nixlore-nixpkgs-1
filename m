From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyperv-guest: drop fb_hyperv in favor of drm_hyperv
Date: Sat, 11 Jan 2025 21:34:41 +0000
Message-ID: <372743.rc1912241191@nixpkgs.nixlore.dev>
In-Reply-To: <372743.patch.c00e9ebd9d2a@nixpkgs.nixlore.dev>
References: <372743@nixpkgs.nixlore.dev> <372743.patch.c00e9ebd9d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372743#discussion_r1912241191
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -525,6 +525,8 @@ let
>          DRM_I915_GVT_KVMGT = module;
>          # Enable Hyper-V Synthetic DRM Driver
>          DRM_HYPERV = whenAtLeast "5.14" module;
> +        # And disable the legacy framebuffer driver
> +        FB_HYPERV = no;

If i understand correctly `FB_HYPERV` gets replaced by DRM_`HYPERV` and is disabled before. 
As we still have `5.4` and `5.10` kernels in nixpkgs, does it make sense to just disable it, if `FB_HYPERV` is available (so past `5.14`)?
