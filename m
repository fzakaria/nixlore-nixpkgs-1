From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Tue, 03 Jun 2025 07:28:38 +0000
Message-ID: <413255.c2933887059@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2933887059
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking some more into the dlopen issue. As suspected, `dlopen` will search in all sorts of paths in the nix store, but it will skip `/usr/lib64` on my openSUSE setup (confirmed this via strace).

> The path to libvulkan.so should be known be known at compile time (it's "${vulkan-loader}/lib/libvulkan.so"),

Why though? It's the emulated application that depends on Vulkan, not FEX itself, so FEX seems like the wrong place to inject a `vulkan-loader` package dependency into. Note that we're planning on massively scaling up the number of libraries we forward in FEX, so such a dependency would need to be added for every single supported library.

> if necessary this can be hardcoded into the dlopen call

Sadly using `dlopen("/usr/lib64/libvulkan.so")` will just fail later down the road when the Vulkan loader attempts to load its own dependencies (`libz.so` & friends).

> But also does dlopen not respect RPATH? That should also contain "${vulkan-loader}/lib", and then dlopen("libvulkan.so") or something similar should just work.

Now that I understand a little bit better what RPATH is: Does this require adding `vulkan-loader` as a dependency to FEX, and if not then what use cases would this help with? (Note that FEX is typically ran on proprietary programs, which generally aren't built with nix.)

EDIT: Actually, even when using `vulkan-loader` the same problem comes up: libvulkan.so.1 will be found from the nix-store, but the actual host driver (as listed by absolute path in /usr/share/vulkan/icd.d/xxx_icd.aarch64.json) can't be loaded since it still depends on e.g. `/usr/lib64/libz.so.1`. Meanwhile, it seems that I can't use `LD_LIBRARY_PATH=/usr/lib64` since that overrides libc as well, which breaks the nix-built FEX entirely.
