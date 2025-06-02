From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 19:34:51 +0000
Message-ID: <413255.c2932180457@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2932180457
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To test this feature locally, make sure to run FEXConfig and set up the appropriate paths in the _Libraries_ tab (`fex-emu/HostThunks` and `fex-emu/GuestThunks` from the nix-store, respectively).

Could elaborate a bit more on this? What paths should be set exactly? Are the defaults appropriate?

For me this PR works and I can run Portal 2 fine, but this feels a bit too easy... How can I verify that it's actually running with the forwarded libraries?

Also I noticed that the `HostThunks` are located at `/nix/store/...-fex-.../nix/store/...-fex.../lib/fex-emu/HostThunks`, somehow the `$out` path is getting appended to itself.

> Unfortunately there is a fundamental roadblock I'm unsure how to resolve: To enable library forwarding (for example for libvulkan), FEX uses a libvulkan-host.so wrapper library that dlopen()s the true ARM64 libvulkan.so installed on the host. Currently that dlopen call fails, since it only searches the nix store. Looking in the nix store doesn't really make sense here though, since FEX is more of a runtime and the true library consumer is the emulated application (which itself is typically not built by nix).

> This problem isn't exclusive to Vulkan but probably applies to all other libraries FEX can forward. I'm guessing there is a "right way" to do this on NixOS, but ideally a non-NixOS nix-shell should be able to just load an externally managed /usr/lib64/libvulkan.so without further ado.

Could you explain in a little more detail how all this is supposed to work? Here is my current understanding:
- When a guest program tries to open something that looks like a `libvulkan.so`, FEX instead opens `libvulkan-host.so` (which is an aarch64-linux lib), and sets up all the magic required for the guest to call into it.
- `libvulkan-host.so` is just a shim that `dlopen`s a `libvulkan.so` from the host, and just forwards all the calls.
- The path to `libvulkan.so` should be known be known at compile time (it's `"${vulkan-loader}/lib/libvulkan.so"`), if necessary this can be hardcoded into the `dlopen` call. But also does `dlopen` not respect RPATH? That should also contain `"${vulkan-loader}/lib"`, and then `dlopen("libvulkan.so")` or something similar should just work.
