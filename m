From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyperv-guest: drop fb_hyperv in favor of drm_hyperv
Date: Tue, 14 Jan 2025 06:47:52 +0000
Message-ID: <372743.rc1914325378@nixpkgs.nixlore.dev>
In-Reply-To: <372743.rc1913010316@nixpkgs.nixlore.dev>
References: <372743@nixpkgs.nixlore.dev> <372743.rc1913010316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372743#discussion_r1914325378
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -525,6 +525,8 @@ let
>          DRM_I915_GVT_KVMGT = module;
>          # Enable Hyper-V Synthetic DRM Driver
>          DRM_HYPERV = whenAtLeast "5.14" module;
> +        # And disable the legacy framebuffer driver when we have the new one
> +        FB_HYPERV = whenOlder "5.14" yes;

OK just forcing it to no for newer ones and doing nothing for older ones does what we want.
