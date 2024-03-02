From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkaninfo doesn't work (dynamic linking problem)
Date: Sat, 02 Mar 2024 04:11:32 +0000
Message-ID: <292711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292711
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `vulkaninfo`

```
ERROR: [Loader Message] Code 0 : /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_dzn.so)
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_dzn.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_intel_hasvk.so)
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_intel_hasvk.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_intel.so)
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_intel.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_lvp.so)
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_lvp.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_nouveau.so)
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_nouveau.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_radeon.so)
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_radeon.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_virtio.so)
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_virtio.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/vulkaninfo.h:676:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
```

### Steps To Reproduce
1. Add vulkan packages to `hardware.opengl.extraPackages`
2. Try to run `vulkaninfo` (it seems to be added automatically to default profile but I also tried nix-shell)

### Expected behavior
It loads driver successfully

### Additional context
```
% ldd /nix/var/nix/profiles/default/bin/vulkaninfo
	linux-vdso.so.1 (0x00007fff23947000)
	libdl.so.2 => /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libdl.so.2 (0x00007f6f93561000)
	libwayland-client.so.0 => /nix/store/ghxl1zrfnvh69dmv7xa1swcbyx06va4y-wayland-1.22.0/lib/libwayland-client.so.0 (0x00007f6f9354f000)
	libxcb.so.1 => /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb.so.1 (0x00007f6f93524000)
	libX11.so.6 => /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib/libX11.so.6 (0x00007f6f933df000)
	libstdc++.so.6 => /nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007f6f93000000)
	libm.so.6 => /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libm.so.6 (0x00007f6f932fd000)
	libgcc_s.so.1 => /nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x00007f6f932dc000)
	libc.so.6 => /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6 (0x00007f6f92e1a000)
	libffi.so.8 => /nix/store/9w5faa08asvglqhywg43nrz2vh0asfn0-libffi-3.4.4/lib/libffi.so.8 (0x00007f6f932cf000)
	libXau.so.6 => /nix/store/10xhalx3x9vqkq0gi5qg43nlgn2vqs8n-libXau-1.0.11/lib/libXau.so.6 (0x00007f6f932c8000)
	libXdmcp.so.6 => /nix/store/rqhrdczzdlj43xlsp3fz73r0d5i0pqxs-libXdmcp-1.1.4/lib/libXdmcp.so.6 (0x00007f6f932c0000)
	libpthread.so.0 => /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libpthread.so.0 (0x00007f6f932bb000)
	/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib64/ld-linux-x86-64.so.2 (0x00007f6f93568000)
% ldd /nix/store/msw135h75vb6wa2jqmyv9a4p2pqsypsc-mesa-24.0.1-drivers/lib/libvulkan_dzn.so 
	linux-vdso.so.1 (0x00007ffc4e285000)
	libz.so.1 => /nix/store/bnqa606cwwff6ja8l6gz7milm7ajd1zi-zlib-1.3.1/lib/libz.so.1 (0x00007fb7ad0ba000)
	libzstd.so.1 => /nix/store/yzizaw6wqqih1zkg9q1jv0zhj8ygqxb0-zstd-1.5.5/lib/libzstd.so.1 (0x00007fb7ac930000)
	libxcb.so.1 => /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib/libxcb.so.1 (0x00007fb7ad08f000)
	libX11-xcb.so.1 => /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib/libX11-xcb.so.1 (0x00007fb7ad088000)
	libxcb-dri3.so.0 => /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib/libxcb-dri3.so.0 (0x00007fb7ad082000)
	libxcb-present.so.0 => /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib/libxcb-present.so.0 (0x00007fb7ad07d000)
	libxcb-xfixes.so.0 => /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib/libxcb-xfixes.so.0 (0x00007fb7ad073000)
	libxcb-sync.so.1 => /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib/libxcb-sync.so.1 (0x00007fb7ad06b000)
	libxcb-randr.so.0 => /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib/libxcb-randr.so.0 (0x00007fb7ac91e000)
	libxcb-shm.so.0 => /nix/store/klgd6i59s5dgdv9j8ka78s9ggqp8ijnk-libxcb-1.16/lib/libxcb-shm.so.0 (0x00007fb7ad064000)
	libxshmfence.so.1 => /nix/store/2ihac12p9427ggs7lpkn308zkgcr50lr-libxshmfence-1.3.2/lib/libxshmfence.so.1 (0x00007fb7ac919000)
	libwayland-client.so.0 => /nix/store/1iixlnbx1rh7mrwdr5javns99cylgikr-wayland-1.22.0/lib/libwayland-client.so.0 (0x00007fb7ac907000)
	libdrm.so.2 => /nix/store/0jpykszj3h71fmfajgfzmzr167qhak7p-libdrm-2.4.120/lib/libdrm.so.2 (0x00007fb7ac8ef000)
	libudev.so.1 => /nix/store/kynh7h0jd0vgvfj4ysm99z5405wwx7d1-systemd-minimal-libs-255.2/lib/libudev.so.1 (0x00007fb7ac8a9000)
	libexpat.so.1 => /nix/store/rf6ks8cj035fc6p1prv6alvnl161hilr-expat-2.6.0/lib/libexpat.so.1 (0x00007fb7ac87e000)
	libstdc++.so.6 => /nix/store/9r8z1qr5jhv90fl2457qqml7qgk88fd6-gcc-13.2.0-lib/lib/libstdc++.so.6 (0x00007fb7ac600000)
	libm.so.6 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/libm.so.6 (0x00007fb7ac51e000)
	libgcc_s.so.1 => /nix/store/9r8z1qr5jhv90fl2457qqml7qgk88fd6-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x00007fb7ac4f9000)
	libc.so.6 => /nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib/libc.so.6 (0x00007fb7ac310000)
	libXau.so.6 => /nix/store/3hqdcdym2v1i2g57xpma73fg5fa4qh3y-libXau-1.0.11/lib/libXau.so.6 (0x00007fb7ac877000)
	libXdmcp.so.6 => /nix/store/srh9dmhzc1zg1cwmndhagxiaswmjnvmp-libXdmcp-1.1.4/lib/libXdmcp.so.6 (0x00007fb7ac86f000)
	libffi.so.8 => /nix/store/5r3r06j8hzvb2cm0sjhdadgdmzrfh3nj-libffi-3.4.4/lib/libffi.so.8 (0x00007fb7ac2ff000)
	libcap.so.2 => /nix/store/kq1mi3d2sz8zazzfdig01fdfji218ja8-libcap-2.69-lib/lib/libcap.so.2 (0x00007fb7ac2f3000)
	/nix/store/8mc30d49ghc8m5z96yz39srlhg5s9sjj-glibc-2.38-44/lib64/ld-linux-x86-64.so.2 (0x00007fb7ad0da000)
```

It looks like vulkan-tools were not updated to newest glibc?

### Notify maintainers
@Ralith 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05pre590113.1536926ef562`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292711
