From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waypipe: failed to load libavcodec
Date: Fri, 17 Jan 2025 18:02:11 +0000
Message-ID: <374595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374595
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When running waypipe with a video codec, for example with `--video=h264,hw`, it fails to find libavcodec.so (ffmpeg) and disables video encoding/decoding of the surface buffer stream entirely (not even a fallback to software encoding works, because that is also provided by ffmpeg).

### Steps to reproduce

Run `waypipe --video=<options> ssh user@host <command>`.
`<options>` can be any combination of video codec (`h264`, `vp9`, `av1`, but not `none`) and settings (`hw`,`sw`,`bpf`).

### Expected behaviour

Waypipe uses video encoding/decoding (using HW acceleration if supported by hardware)

### Screenshots

_No response_

### Relevant log output
```console
[87.282166 ERR waypipe-server(37938) video.rs:600] Failed to load libavcodec (+ libavutil, etc.): libavcodec.so: cannot open shared object file: No such file or directory. Video encoding/decoding is disabled.
```
### Additional context

ffmpeg is included in waypipe's buildInputs. However, it doesn't show up in the output of `ldd $(readlink -f $(which waypipe))`:
```
	linux-vdso.so.1 (0x00007ffd2a7e9000)
	libzstd.so.1 => /nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6/lib/libzstd.so.1 (0x00007f7b3c32c000)
	liblz4.so.1 => /nix/store/png303rlwchszvb9hdq9cx40aw2bg940-lz4-1.10.0-lib/lib/liblz4.so.1 (0x00007f7b3c660000)
	libgcc_s.so.1 => /nix/store/17v0ywnr3akp85pvdi56gwl99ljv95kx-gcc-14-20241116-libgcc/lib/libgcc_s.so.1 (0x00007f7b3c2fe000)
	libc.so.6 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6 (0x00007f7b3c000000)
	/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007f7b3c6a2000)
```
The ldd output for waypipe 0.9.2 is much longer, and includes libavcodec:
```
	linux-vdso.so.1 (0x00007ffc4b718000)
	libgbm.so.1 => /nix/store/cqaksq7jrlcyc5r0z6plzfkca91w12v7-mesa-libgbm-24.3.2/lib/libgbm.so.1 (0x00007f1e8eade000)
	liblz4.so.1 => /nix/store/png303rlwchszvb9hdq9cx40aw2bg940-lz4-1.10.0-lib/lib/liblz4.so.1 (0x00007f1e8ea9e000)
	libzstd.so.1 => /nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6/lib/libzstd.so.1 (0x00007f1e8e9ca000)
	libavcodec.so.61 => /nix/store/x8j2nr5qmikfaggl34wpm1dlldb7ik06-ffmpeg-7.1-lib/lib/libavcodec.so.61 (0x00007f1e8d4f1000)
	libavutil.so.59 => /nix/store/x8j2nr5qmikfaggl34wpm1dlldb7ik06-ffmpeg-7.1-lib/lib/libavutil.so.59 (0x00007f1e8c3d8000)
	libswscale.so.8 => /nix/store/x8j2nr5qmikfaggl34wpm1dlldb7ik06-ffmpeg-7.1-lib/lib/libswscale.so.8 (0x00007f1e8c330000)
	libva.so.2 => /nix/store/70arbsg7jnk75wh08hnxrnlhgfmscmq5-libva-2.22.0/lib/libva.so.2 (0x00007f1e8c2f8000)
	libwayland-client.so.0 => /nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1/lib/libwayland-client.so.0 (0x00007f1e8c2e5000)
	libc.so.6 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6 (0x00007f1e8c0e0000)
	libdrm.so.2 => /nix/store/2dswcl0x04gvni6aiz7fb54d80vl2kjp-libdrm-2.4.123/lib/libdrm.so.2 (0x00007f1e8c0c6000)
	libm.so.6 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libm.so.6 (0x00007f1e8bfdd000)
	libvulkan.so => /nix/store/108rkb6zvfij7h9q1fqazmvdqrcp9wm8-vulkan-loader-1.3.296.0/lib/libvulkan.so (0x00007f1e8bf5c000)
	libswresample.so.5 => /nix/store/x8j2nr5qmikfaggl34wpm1dlldb7ik06-ffmpeg-7.1-lib/lib/libswresample.so.5 (0x00007f1e8bf3c000)
	libvpx.so.9 => /nix/store/hdyxaij25fpq2smdi151837fg8yagpi1-libvpx-1.15.0/lib/libvpx.so.9 (0x00007f1e8bbcc000)
	libwebpmux.so.3 => /nix/store/75v06fahb45kf0rcq37957n93jxka2cf-libwebp-1.4.0/lib/libwebpmux.so.3 (0x00007f1e8bbbe000)
	liblzma.so.5 => /nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3/lib/liblzma.so.5 (0x00007f1e8bb8b000)
	libcelt0.so.2 => /nix/store/5zl44nypd8nx6x1p333kh6xpi2fi2plk-celt-0.11.3/lib/libcelt0.so.2 (0x00007f1e8bb70000)
	libdav1d.so.7 => /nix/store/2zq6mih79zkr2qssby2pxqh47g69az0s-dav1d-1.5.0/lib/libdav1d.so.7 (0x00007f1e8b98d000)
	libzvbi.so.0 => /nix/store/s4rnnw4h0bplvhjwblxjg0rhbdcbzdi6-zvbi-0.2.43/lib/libzvbi.so.0 (0x00007f1e8b8f9000)
	libaom.so.3 => /nix/store/cgw63wf51z3vlzaddcdkvqiflns1kbz8-libaom-3.11.0/lib/libaom.so.3 (0x00007f1e8b118000)
	libmp3lame.so.0 => /nix/store/8cg6pzps1b7mbkk5v9b9jkkrpr81xqfa-lame-3.100-lib/lib/libmp3lame.so.0 (0x00007f1e8b09b000)
	libopenjp2.so.7 => /nix/store/m1f0gvzhahvsrb0zjjb1p5km7dfi5fdh-openjpeg-2.5.2/lib/libopenjp2.so.7 (0x00007f1e8b022000)
	libopus.so.0 => /nix/store/pq3bgq1fik2hp7x5g7zgdgzs7ks4xfj1-libopus-1.5.2/lib/libopus.so.0 (0x00007f1e8afb7000)
	libspeex.so.1 => /nix/store/scfxbrpnw9y7bgnll900w449dlsqpf67-speex-1.2.1/lib/libspeex.so.1 (0x00007f1e8af9a000)
	libSvtAv1Enc.so.2 => /nix/store/jykx3gaxmm8rnxvcdp3m40s6wc5v2l3g-svt-av1-2.3.0/lib/libSvtAv1Enc.so.2 (0x00007f1e8a6d5000)
	libtheoraenc.so.1 => /nix/store/x2cqk7prnnhli0585n9v4mxmzdcg9kpn-libtheora-1.1.1/lib/libtheoraenc.so.1 (0x00007f1e8a690000)
	libtheoradec.so.1 => /nix/store/x2cqk7prnnhli0585n9v4mxmzdcg9kpn-libtheora-1.1.1/lib/libtheoradec.so.1 (0x00007f1e8a66f000)
	libvorbis.so.0 => /nix/store/fxd497d85p3j3vh36ka5xmikcrib0vsz-libvorbis-1.3.7/lib/libvorbis.so.0 (0x00007f1e8a635000)
	libvorbisenc.so.2 => /nix/store/fxd497d85p3j3vh36ka5xmikcrib0vsz-libvorbis-1.3.7/lib/libvorbisenc.so.2 (0x00007f1e8a589000)
	libwebp.so.7 => /nix/store/75v06fahb45kf0rcq37957n93jxka2cf-libwebp-1.4.0/lib/libwebp.so.7 (0x00007f1e8a4d9000)
	libx264.so.164 => /nix/store/64r4q0wr6kfg61dx5q4ks9pgp7x1pz9j-x264-0-unstable-2023-10-01-lib/lib/libx264.so.164 (0x00007f1e8a1aa000)
	libx265.so.209 => /nix/store/0dszincd4731qz91m72kxbyr40c1s5vz-x265-3.6/lib/libx265.so.209 (0x00007f1e88e47000)
	libxvidcore.so.4 => /nix/store/dz8j5wz4dl53klbrzrd1hkcpzlk120hp-xvidcore-1.3.7/lib/libxvidcore.so.4 (0x00007f1e88d2d000)
	libz.so.1 => /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1/lib/libz.so.1 (0x00007f1e88d0e000)
	libva-drm.so.2 => /nix/store/70arbsg7jnk75wh08hnxrnlhgfmscmq5-libva-2.22.0/lib/libva-drm.so.2 (0x00007f1e88d07000)
	libvdpau.so.1 => /nix/store/sjn1c235zczjzr8g3wyrckssf6bdf31g-libvdpau-1.5/lib/libvdpau.so.1 (0x00007f1e88d00000)
	libX11.so.6 => /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10/lib/libX11.so.6 (0x00007f1e88bb0000)
	libOpenCL.so.1 => /nix/store/hxqvjpkmfd69d16al5vka7hnlqwzg6fn-ocl-icd-2.3.2/lib/libOpenCL.so.1 (0x00007f1e88b7e000)
	libffi.so.8 => /nix/store/r04wysx6yl7ys1rdv1b1lih6in1810r0-libffi-3.4.6/lib/libffi.so.8 (0x00007f1e88b6d000)
	/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007f1e8eae7000)
	libdl.so.2 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libdl.so.2 (0x00007f1e88b66000)
	libsoxr.so.0 => /nix/store/gss8nrhdm76bixdzmgjnx4p4k4gjmpd0-soxr-0.1.3/lib/libsoxr.so.0 (0x00007f1e88ae9000)
	libpthread.so.0 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libpthread.so.0 (0x00007f1e88ae4000)
	libstdc++.so.6 => /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libstdc++.so.6 (0x00007f1e88872000)
	libgcc_s.so.1 => /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libgcc_s.so.1 (0x00007f1e88842000)
	libsharpyuv.so.0 => /nix/store/75v06fahb45kf0rcq37957n93jxka2cf-libwebp-1.4.0/lib/libsharpyuv.so.0 (0x00007f1e88838000)
	libvmaf.so.3 => /nix/store/wvrxszldz4jcmpcxkl5rzvb3709kr0gk-libvmaf-3.0.0/lib/libvmaf.so.3 (0x00007f1e8872b000)
	libogg.so.0 => /nix/store/bn73l338l5x493xzj0rh90a9pxw9ldg6-libogg-1.3.5/lib/libogg.so.0 (0x00007f1e88720000)
	libmvec.so.1 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libmvec.so.1 (0x00007f1e88627000)
	librt.so.1 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/librt.so.1 (0x00007f1e88620000)
	libnuma.so.1 => /nix/store/m9f8ydylkx8rzj75mpsy616abkij21fx-numactl-2.0.18/lib/libnuma.so.1 (0x00007f1e88611000)
	libXext.so.6 => /nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6/lib/libXext.so.6 (0x00007f1e885fc000)
	libxcb.so.1 => /nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0/lib/libxcb.so.1 (0x00007f1e885cf000)
	libgomp.so.1 => /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libgomp.so.1 (0x00007f1e8857c000)
	libatomic.so.1 => /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib/lib/libatomic.so.1 (0x00007f1e88570000)
	libXau.so.6 => /nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11/lib/libXau.so.6 (0x00007f1e8856b000)
	libXdmcp.so.6 => /nix/store/c9gk656q2x8av467r06hcjag31drjfzh-libXdmcp-1.1.5/lib/libXdmcp.so.6 (0x00007f1e88563000)
```
**It's important to note that with version 0.10.0, waypipe was rewritten in Rust**. Some features were dropped, and some C dependencies were probably replaced with Rust crates that are statically linked.\
However, ffmpeg is still being used and included via `wrap-ffmpeg` subpackage: https://gitlab.freedesktop.org/mstoeckl/waypipe/-/tree/master/wrap-ffmpeg \
While I'm not familiar with how wrapping C libraries in Rust works; what is curious to me is that the same mechanism is used for the lz4 and zstd C dependencies, and they _do_ show up in the `ldd` output (libgbm does not, but that might be because it's part of mesa, which is provided at `/run/opengl-driver`).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250114.eb62e6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/2csx2kkb2hxyxhhmg2xs9jfyypikwwk6-source`

### Notify maintainers

---
@Mic92
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374595
