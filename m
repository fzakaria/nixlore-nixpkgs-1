From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXpresent: add xorg.libXfixes to propagated build inputs
Date: Sat, 06 Jul 2024 19:33:22 +0000
Message-ID: <323461.c2211895429@nixpkgs.nixlore.dev>
In-Reply-To: <323461@nixpkgs.nixlore.dev>
References: <323461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323461#issuecomment-2211895429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I encountered the following on mpv aarch64 hence the backport label:

 ```
 [112/297] Compiling C object libmpv.so.2.2.0.p/video_fmt-conversion.c.o
er-1.2.4/include -I/nix/store/z5cza103hdpi5wmh422v1byj0zm9i74w-libXext-1.3.6-dev/include -I/nix/store/vqnp4c9npc39x6ri3zg1v0ad40v5cyas-libXpresent-1.0.1/include -I/nix/store/9ax1p7bzp7bv26hl
lff3i2lmf3sjv62k-libXrandr-1.5.4-dev/include -I/nix/store/im73c70z1zkb45prm6vs12gpdkp749jq-libXv-1.0.12-dev/include -I/nix/store/cdl7n67dcvgwrdr5ikgyc6wjrq43h4j8-libglvnd-1.7.0-dev/include -
I/nix/store/r72hzrxyafvri938d5b9jinlqv4rgipc-vulkan-headers-1.3.283.0/include -I/nix/store/sli6yiyy5331aph604g8p695l2qnzzfv-nv-codec-headers-11.1.5.2/include -I/nix/store/wpwm0ibpqphwkpi23w9
zdhid7y3qhl5z-libva-2.21.0-dev/include -I/nix/store/c88fyvkpr2bpw7g7bmbiiar626cn17wg-libvdpau-1.5-dev/include -fvisibility=hidden -fdiagnostics-color=always -Wall -Winvalid-pch -std=c11 -D_G
NU_SOURCE -D_FILE_OFFSET_BITS=64 -Werror=implicit-function-declaration -Wempty-body -Wdisabled-optimization -Wstrict-prototypes -Wno-format-zero-length -Wno-redundant-decls -Wvla -Wno-format
-truncation -Wimplicit-fallthrough -fno-math-errno -Wformat -Werror=format-security -Wundef -Wmissing-prototypes -Wshadow -Wno-switch -Wparentheses -Wpointer-arith -Wno-pointer-sign -Wno-unu
sed-result -fPIC -D_REENTRANT -pthread -MD -MQ libmpv.so.2.2.0.p/video_out_x11_common.c.o -MF libmpv.so.2.2.0.p/video_out_x11_common.c.o.d -o libmpv.so.2.2.0.p/video_out_x11_common.c.o -c ..
/video/out/x11_common.c
In file included from ../video/out/x11_common.c:39:
/nix/store/vqnp4c9npc39x6ri3zg1v0ad40v5cyas-libXpresent-1.0.1/include/X11/extensions/Xpresent.h:31:10: fatal error: X11/extensions/Xfixes.h: No such file or directory
   31 | #include <X11/extensions/Xfixes.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[119/297] Compiling C object libmpv.so.2.2.0.p/misc_thread_pool.c.o
[120/297] Compiling C object libmpv.so.2.2.0.p/video_out_dr_helper.c.o
[121/297] Compiling C object libmpv.so.2.2.0.p/sub_filter_jsre.c.o
[122/297] Compiling C object libmpv.so.2.2.0.p/video_out_dither.c.o
```
