From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: fix vulkan support
Date: Mon, 17 Feb 2025 01:38:40 +0000
Message-ID: <378184.rc1957482940@nixpkgs.nixlore.dev>
In-Reply-To: <378184.patch.5ac182a7c262@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev> <378184.patch.5ac182a7c262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184#discussion_r1957482940
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
> @@ -147,10 +148,21 @@ let
> [...]
> +    ++ optionals (enableVideoAcceleration && !enableVulkan) [
> +      "AcceleratedVideoDecodeLinuxGL"
> +    ]
> +    # As of right now DefaultANGLEVulkan and VulkanFromANGLE flags have not been set since I am not able to get it working
> +    # More information on vulkan:
> +    # https://chromium.googlesource.com/chromium/src/+/5482210941a94d70406b8da962426e4faca7fce4/docs/gpu/vaapi.md#vaapi-on-linux-with-vulkan
> +    ++ optionals enableVulkan [
> +      "VaapiOnNvidiaGPUs"

Does not seem to hurt running on AMDGPU
