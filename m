From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Tue, 03 Jun 2025 11:02:06 +0000
Message-ID: <413255.c2934699487@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2934699487
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why though? It's the emulated application that depends on Vulkan, not FEX itself, so FEX seems like the wrong place to inject a `vulkan-loader` package dependency into.

Well the emulated application depends on the x86 vulkan-loader. How would you guarantee that an aarch64 vulkan-loader is even present on the system? I don't see any other way than just adding it as a dep of FEX.

> Note that we're planning on massively scaling up the number of libraries we forward in FEX, so such a dependency would need to be added for every single supported library.

Indeed that seems like an issue. For now I would just kick this issue down the road, and focus on the currently available forwarded libraries.

> Sadly using `dlopen("/usr/lib64/libvulkan.so")`

Nothing guarantees that `/usr/lib64/libvulkan.so` either exists, or if it does it's an aarch64 and not an arm lib.

> Now that I understand a little bit better what RPATH is: Does this require adding `vulkan-loader` as a dependency to FEX, and if not then what use cases would this help with?

Yes, I think for now we should add vulkan-loader as a dep.
