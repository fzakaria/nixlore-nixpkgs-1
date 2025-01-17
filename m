From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waypipe: failed to load libavcodec
Date: Fri, 17 Jan 2025 22:50:43 +0000
Message-ID: <374595.c2599336743@nixpkgs.nixlore.dev>
In-Reply-To: <374595@nixpkgs.nixlore.dev>
References: <374595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374595#issuecomment-2599336743
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue. In the upstream source, the builds.rs for the ffmpeg FFI generation via bindgen configures dynamic loading:
```rust
    args.push(OsStr::new("--dynamic-loading"));
    args.push(OsStr::new("ffmpeg"));
```
[source](https://gitlab.freedesktop.org/mstoeckl/waypipe/-/blob/cb53f342af8a3009561e0566ed81962acbde6fc0/wrap-ffmpeg/build.rs#L110-111)

This is also done for libgbm ([source](https://gitlab.freedesktop.org/mstoeckl/waypipe/-/blob/cb53f342af8a3009561e0566ed81962acbde6fc0/wrap-gbm/build.rs#L76-77l)), but not for lv4 and zstd.

The problem is that the ffmpeg lib path is not included in the binary's RPATH:
```
$ readelf -d $(readlink -f $(which waypipe))

Dynamic section at offset 0x1f10e0 contains 33 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libzstd.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [liblz4.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/74ygscwzi6h7p2453dxn887qr88h6fnd-vulkan-tools-1.3.296.0/lib:/nix/store/108rkb6zvfij7h9q1fqazmvdqrcp9wm8-vulkan-loader-1.3.296.0/lib:/nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1/lib:/nix/store/bwwcm2rgbx513y8sd06br7xbmll3na3w-egl-wayland-1.1.17/lib:/nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6/lib:/nix/store/png303rlwchszvb9hdq9cx40aw2bg940-lz4-1.10.0-lib/lib:/nix/store/17v0ywnr3akp85pvdi56gwl99ljv95kx-gcc-14-20241116-libgcc/lib]
[...]
```

This can be fixed by adding `ffmpeg.lib` to the `runtimeDependencies`.

What I'm now unclear about is whether anything needs to be done about libgbm.
