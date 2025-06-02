From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 21:19:08 +0000
Message-ID: <413255.c2932531058@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2932531058
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To test this feature locally, make sure to run FEXConfig and set up the appropriate paths in the _Libraries_ tab (`fex-emu/HostThunks` and `fex-emu/GuestThunks` from the nix-store, respectively).
>
> Could elaborate a bit more on this? What paths should be set exactly? Are the defaults appropriate?
>
> For me this PR works and I can run Portal 2 fine, but this feels a bit too easy... How can I verify that it's actually running with the forwarded libraries?

Thanks for checking back on this: The defaults will *not* enable any library forwarding, so instead do the following:
* In FEXConfig's Libraries tab, tick the checkboxes for libraries that should use forwarding
* ~~In FEXConfig's Libraries tab, set *Host library folder* to `/nix/store/<fex>/lib/fex-emu/HostThunks` and *Guest library folder* to `/nix/store/<fex>/share/fex-emu/GuestThunks` (nixpkgs should probably just patch FEX to hardcode this path)~~ (no longer needed)
* ~~For 32-bit applications you need to manually edit `~/.fex-emu/Config.json` and point the ThunkHostLibs32 and ThunkGuestLibs32 keys to the corresponding `HostThunk_32` and `GuestThunks_32` paths.~~ (no longer needed)

If set up properly and library forwarding successfully kicks in, FEX should log a `LoadLib:` message for each forwarded library loaded by the emulated application (this is printed to FEXServer or stderr, depending on your logging configuration in FEXConfig):

> [DEBUG] LoadLib: libvulkan -> /nix/store/<fex>/lib/fex-emu/HostThunks/libvulkan-host.so

> Could you explain in a little more detail how all this is supposed to work? Here is my current understanding:

You got it mostly right. We can't entirely rely on magic though, so each of the layers is a bit thicker than you might expect:

* FEX never exposes the "true" x86 libvulkan.so to the guest. Instead, FEX intercepts any filesystem syscalls that touch libvulkan.so and returns a custom `libvulkan-guest.so` to the guest. This is still an x86 library, which is why cross-compilation is required in this PR.
* `libvulkan-guest.so` exports the same functions that the original library exported, but each function is a stub that triggers a FEX-specific architecture transition to call into the corresponding function from `libvulkan-host.so`. (Depending on the library and on the function, more bespoke logic may be involved.)
* `libvulkan-host.so` (indeed an aarch64-linux lib) also exports the same functions as the original library. This library will query function pointers from the host aarch64 `libvulkan.so` via dlopen and dlsym, so that its function implementations can invoke the true host implementation. (Again, depending on the library and on the function, more bespoke logic may be involved.)

Due to how flexible the system needs to be to deal with all the oddities in each library, I implemented custom tooling for FEX to automate part of the boilerplate required in all this process:
* This is the `thunkgen` tool in `FEX/ThunkLibs/Generator`
* It parses library headers using libclang, parses function declarations along with parameters, and generates the boilerplate used for `libvulkan-guest.so` and for `libvulkan-host.so`
* `thunkgen` parses the library headers four times: Once in the 32-bit guest context (x86), once in the 64-bit guest context (x86_64), and twice in the host context (arm64). This is done to detect any potential data layout differences between the architectures and emit struct repacking logic as needed. That's also why a dev rootfs is needed with x86 headers.

It gets more complicated once you involve things like function pointers, but as far as packaging is concerned I've already gone into more detail than you probably cared about :)

> The path to `libvulkan.so` should be known be known at compile time (it's `"${vulkan-loader}/lib/libvulkan.so"`), if necessary this can be hardcoded into the `dlopen` call. But also does `dlopen` not respect RPATH? That should also contain `"${vulkan-loader}/lib"`, and then `dlopen("libvulkan.so")` or something similar should just work.

I'm not familiar with RPATH ~~, but I do remember some messages in the build logs about it that only came up with nix. Perhaps related? I'll look again once I fix my nix environment~~. I remembered incorrectly. Doesn't look like `LD_DEBUG=libs` works with nix, so I'm not sure how to get more information out of it than "it doesn't work".
