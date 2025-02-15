From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable v4l2 video decoder for hardware acceleratation on aarch64
Date: Sat, 15 Feb 2025 23:16:18 +0000
Message-ID: <380546.c2661142737@nixpkgs.nixlore.dev>
In-Reply-To: <380546@nixpkgs.nixlore.dev>
References: <380546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380546#issuecomment-2661142737
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this does what you want? The current builds do have VAAPI enabled, but it only works (at least on AMD) with Vulkan, needing the following flags: `--enable-features=Vulkan,VaapiIgnoreDriverChecks,DefaultANGLEVulkan,VulkanFromANGLE --use-gl=angle --use-angle=vulkan`. AFAIK on Intel you can make it work without Vulkan but Vulkan seems to work pretty ok.

I don't think that build flag is related to what's needed to get HW video decoding.
