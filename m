From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Mon, 16 Dec 2024 22:30:14 +0000
Message-ID: <363390.c2546991304@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2546991304
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> try
> 
> ```diff
>    postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
>      substituteInPlace xpra/platform/posix/features.py \
>        --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
> +
> +    patchShebangs fs/bin/build_cuda_kernels.py
>    '';
> ```

That just causes an even weirder error.
```
[ 1/43] Cythonizing xpra/buffers/cyxor.pyx
[ 2/43] Cythonizing xpra/buffers/membuf.pyx
[ 3/43] Cythonizing xpra/buffers/xxh.pyx
[ 4/43] Cythonizing xpra/codecs/argb/argb.pyx
[ 5/43] Cythonizing xpra/codecs/csc_cython/converter.pyx
[ 6/43] Cythonizing xpra/codecs/drm/drm.pyx
[ 7/43] Cythonizing xpra/codecs/jpeg/decoder.pyx
[ 8/43] Cythonizing xpra/codecs/jpeg/encoder.pyx
[ 9/43] Cythonizing xpra/codecs/nvidia/nvenc/encoder.pyx
[10/43] Cythonizing xpra/codecs/v4l2/virtual.pyx
[11/43] Cythonizing xpra/codecs/vpx/decoder.pyx
[12/43] Cythonizing xpra/codecs/vpx/encoder.pyx
[13/43] Cythonizing xpra/codecs/webp/decoder.pyx
[14/43] Cythonizing xpra/codecs/webp/encoder.pyx
[15/43] Cythonizing xpra/codecs/x264/encoder.pyx
[16/43] Cythonizing xpra/gtk/bindings/atoms.pyx
[17/43] Cythonizing xpra/gtk/bindings/gobject.pyx
[18/43] Cythonizing xpra/gtk/cairo_image.pyx
[19/43] Cythonizing xpra/net/lz4/lz4.pyx
[20/43] Cythonizing xpra/net/rencodeplus/rencodeplus.pyx
[21/43] Cythonizing xpra/net/vsock/vsock.pyx
[22/43] Cythonizing xpra/net/websockets/mask.pyx
[23/43] Cythonizing xpra/platform/posix/netdev_query.pyx
[24/43] Cythonizing xpra/server/cystats.pyx
[25/43] Cythonizing xpra/server/pam.pyx
[26/43] Cythonizing xpra/server/window/motion.pyx
[27/43] Cythonizing xpra/util/rectangle.pyx
[28/43] Cythonizing xpra/x11/bindings/core.pyx
[29/43] Cythonizing xpra/x11/bindings/display_source.pyx
[30/43] Cythonizing xpra/x11/bindings/events.pyx
[31/43] Cythonizing xpra/x11/bindings/keyboard.pyx
[32/43] Cythonizing xpra/x11/bindings/posix_display_source.pyx
[33/43] Cythonizing xpra/x11/bindings/randr.pyx
[34/43] Cythonizing xpra/x11/bindings/record.pyx
[35/43] Cythonizing xpra/x11/bindings/res.pyx
[36/43] Cythonizing xpra/x11/bindings/wait_for_x_server.pyx
[37/43] Cythonizing xpra/x11/bindings/window.pyx
[38/43] Cythonizing xpra/x11/bindings/xi2.pyx
[39/43] Cythonizing xpra/x11/bindings/ximage.pyx
[40/43] Cythonizing xpra/x11/bindings/xwait.pyx
[41/43] Cythonizing xpra/x11/bindings/xwayland.pyx
[42/43] Cythonizing xpra/x11/gtk/bindings.pyx
[43/43] Cythonizing xpra/x11/gtk/display_source.pyx
/nix/store/bwkb907myixfzzykp21m9iczkhrq5pfy-binutils-2.43.1/bin/ld: cannot find -lnvidia-encode: No such file or directory
collect2: error: ld returned 1 exit status
error: command '/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc' failed with exit code 1
error: builder for '/nix/store/k398b4f9jaz9imxq21ma9iw99b3d5f77-xpra-6.2.1.drv' failed with exit code 1;
       last 25 log lines:
       > [22/43] Cythonizing xpra/net/websockets/mask.pyx
       > [23/43] Cythonizing xpra/platform/posix/netdev_query.pyx
       > [24/43] Cythonizing xpra/server/cystats.pyx
       > [25/43] Cythonizing xpra/server/pam.pyx
       > [26/43] Cythonizing xpra/server/window/motion.pyx
       > [27/43] Cythonizing xpra/util/rectangle.pyx
       > [28/43] Cythonizing xpra/x11/bindings/core.pyx
       > [29/43] Cythonizing xpra/x11/bindings/display_source.pyx
       > [30/43] Cythonizing xpra/x11/bindings/events.pyx
       > [31/43] Cythonizing xpra/x11/bindings/keyboard.pyx
       > [32/43] Cythonizing xpra/x11/bindings/posix_display_source.pyx
       > [33/43] Cythonizing xpra/x11/bindings/randr.pyx
       > [34/43] Cythonizing xpra/x11/bindings/record.pyx
       > [35/43] Cythonizing xpra/x11/bindings/res.pyx
       > [36/43] Cythonizing xpra/x11/bindings/wait_for_x_server.pyx
       > [37/43] Cythonizing xpra/x11/bindings/window.pyx
       > [38/43] Cythonizing xpra/x11/bindings/xi2.pyx
       > [39/43] Cythonizing xpra/x11/bindings/ximage.pyx
       > [40/43] Cythonizing xpra/x11/bindings/xwait.pyx
       > [41/43] Cythonizing xpra/x11/bindings/xwayland.pyx
       > [42/43] Cythonizing xpra/x11/gtk/bindings.pyx
       > [43/43] Cythonizing xpra/x11/gtk/display_source.pyx
       > /nix/store/bwkb907myixfzzykp21m9iczkhrq5pfy-binutils-2.43.1/bin/ld: cannot find -lnvidia-encode: No such file or directory
       > collect2: error: ld returned 1 exit status
       > error: command '/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc' failed with exit code 1
```
