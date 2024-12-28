From: "Darkflicker" <Darkflicker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Sat, 28 Dec 2024 05:45:28 +0000
Message-ID: <299773.c2564201885@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-2564201885
X-GitHub-Login: Darkflicker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Vulkan generally work on chromium now? I use brave and I see it doesn't have a patch like #293063. I can't get Vulkan enabled in chrome://gpu on either browser

Vulkan works in ungoogled-chromium for me, doesn't work in brave.

**EDIT:** Vulkan works in brave on AMD GPU after installing it with `environment.systemPackages = [ ( pkgs.brave.override { vulkanSupport = true; commandLineArgs = "--enable-features=AcceleratedVideoDecodeLinuxGL,VaapiVideoDecoder,VaapiIgnoreDriverChecks,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE"; } ) ];`
