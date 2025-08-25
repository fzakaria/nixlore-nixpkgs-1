From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 25 Aug 2025 18:38:02 +0000
Message-ID: <413255.rc2298830720@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2298830720
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -49,6 +120,35 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postPatch = ''
> +    substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt ThunkLibs/HostLibs/CMakeLists.txt \
> +      --replace-fail "/usr/include/libdrm" "${devRootFS}/include/libdrm" \
> +      --replace-fail "/usr/include/wayland" "${devRootFS}/include/wayland"
> +
> +    # Add include paths for thunkgen invocation
> +    substituteInPlace ThunkLibs/HostLibs/CMakeLists.txt \
> +      --replace-fail "-- " "-- $(cat ${llvmPackages.stdenv.cc}/nix-support/libc-cflags) $(cat ${llvmPackages.stdenv.cc}/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"

There's a bigger problem though -- the expansion of `$NIX_CFLAGS_COMPILE`. It includes a lot of stuff that the libraries don't need, most notably Qt. With Qt5 that's not a problem, but Qt6 does a very interesting thing... it passes through `vulkan-headers` into `propagatedBuildInputs`. Which then collides with the Vulkan headers in FEX. So the flags have two Vulkan header copies. And then the generator generates duplicate definitions, and the compiler complains.

It's also a problem because Qt5 is deprecated in Nixpkgs and they're trying to remove as much Qt5 stuff as possible before 25.11. So FEX can't just stay on Qt5.

AFAIK there's no way to filter out/prevent propagated build inputs from propagating.

Of course there is the absolutely quick and dirty hack of filtering out the duplicate Vulkan headers:
```
CFLAGS_NO_VULKAN="$(echo "$NIX_CFLAGS_COMPILE" | sed "s# -isystem /nix/store/[^/]*-vulkan-headers-[^/]*/include##")"
```
And then using that instead of `$NIX_CFLAGS_COMPILE`. But I don't think it's a good solution, it's really gnarly and still includes all the unnecessary Qt stuff. I tried changing it to `-isystem ${devRootFS}/include` since I assumed it would have all the right headers, but the thunkgen fails with a `Unsupported parameter type 'const VkDescriptorSetLayoutCreateInfo *'` error. I'm assuming that's a red herring and some other necessary library is missing.

For reference here are the expanded arguments that were passed to thunkgen, please filter out and pass only those that are necessary to build the host thunks:

Arguments
```
--
-idirafter
/nix/store/7bqr0kpvzx5nw1pwj49glpfddc5ahyv3-glibc-2.40-66-dev/include
-fmacro-prefix-map=/nix/store/7bqr0kpvzx5nw1pwj49glpfddc5ahyv3-glibc-2.40-66-dev/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.40-66-dev/include
-isystem
/nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0
-fmacro-prefix-map=/nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0
-isystem
/nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/aarch64-unknown-linux-gnu
-fmacro-prefix-map=/nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/aarch64-unknown-linux-gnu=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/aarch64-unknown-linux-gnu
-frandom-seed=wnj1k9n1s7
-isystem
/nix/store/lag815y6qmi6grzviqyhalk8v8y6gaxz-compiler-rt-libc-19.1.7-dev/include
-fmacro-prefix-map=/nix/store/lag815y6qmi6grzviqyhalk8v8y6gaxz-compiler-rt-libc-19.1.7-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-19.1.7-dev
-isystem
/nix/store/hl1ivqk3mxmsysih2sg4lbayz4v6icva-xxHash-0.8.3/include
-fmacro-prefix-map=/nix/store/hl1ivqk3mxmsysih2sg4lbayz4v6icva-xxHash-0.8.3=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xxHash-0.8.3
-isystem
/nix/store/a8z3zfcjdarn4hx92pf333z28p5jcx0r-fmt-10.2.1-dev/include
-fmacro-prefix-map=/nix/store/a8z3zfcjdarn4hx92pf333z28p5jcx0r-fmt-10.2.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-fmt-10.2.1-dev
-isystem
/nix/store/82zvdd0imia7zlncdhz7n56xap7x631v-clang-19.1.7-dev/include
-fmacro-prefix-map=/nix/store/82zvdd0imia7zlncdhz7n56xap7x631v-clang-19.1.7-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-clang-19.1.7-dev
-isystem
/nix/store/dgp4h1k55in32yijchpg2mf5im420fpj-llvm-19.1.7-dev/include
-fmacro-prefix-map=/nix/store/dgp4h1k55in32yijchpg2mf5im420fpj-llvm-19.1.7-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-llvm-19.1.7-dev
-isystem
/nix/store/mxv2jr4f4g8y75dclb1y1ayy7gs85kcv-ncurses-6.5-dev/include
-fmacro-prefix-map=/nix/store/mxv2jr4f4g8y75dclb1y1ayy7gs85kcv-ncurses-6.5-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5-dev
-isystem
/nix/store/iqpahq7m67djxv2gip24f0bzi3gj94mj-zlib-1.3.1-dev/include
-fmacro-prefix-map=/nix/store/iqpahq7m67djxv2gip24f0bzi3gj94mj-zlib-1.3.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1-dev
-isystem
/nix/store/db9l060kxif5szv9advn9zbxrgjsdd88-alsa-lib-1.2.14-dev/include
-fmacro-prefix-map=/nix/store/db9l060kxif5szv9advn9zbxrgjsdd88-alsa-lib-1.2.14-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-alsa-lib-1.2.14-dev
-isystem
/nix/store/h9a3yng48b5mdlbakyp6z0lk9wdp3lvl-libdrm-2.4.125-dev/include
-fmacro-prefix-map=/nix/store/h9a3yng48b5mdlbakyp6z0lk9wdp3lvl-libdrm-2.4.125-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libdrm-2.4.125-dev
-isystem
/nix/store/6r38zaygzn1xl8wqc11w8qa95z6z3c0n-libglvnd-1.7.0-dev/include
-fmacro-prefix-map=/nix/store/6r38zaygzn1xl8wqc11w8qa95z6z3c0n-libglvnd-1.7.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libglvnd-1.7.0-dev
-isystem
/nix/store/z61g2dz6v4mh3d3srl5sg1gm9j9y3rkq-wayland-1.24.0-dev/include
-fmacro-prefix-map=/nix/store/z61g2dz6v4mh3d3srl5sg1gm9j9y3rkq-wayland-1.24.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-wayland-1.24.0-dev
-isystem
/nix/store/7l1zgmi7q77nj7wbalfhsr9ps6a64d6b-libx11-1.8.12-dev/include
-fmacro-prefix-map=/nix/store/7l1zgmi7q77nj7wbalfhsr9ps6a64d6b-libx11-1.8.12-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libx11-1.8.12-dev
-isystem
/nix/store/ji208rwfzplj3i1r51zmg08phm39cpq8-xorgproto-2024.1/include
-fmacro-prefix-map=/nix/store/ji208rwfzplj3i1r51zmg08phm39cpq8-xorgproto-2024.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xorgproto-2024.1
-isystem
/nix/store/nkvzksvg1z13c0mrdgc8r7lvvm1xkcsn-libxcb-1.17.0-dev/include
-fmacro-prefix-map=/nix/store/nkvzksvg1z13c0mrdgc8r7lvvm1xkcsn-libxcb-1.17.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxcb-1.17.0-dev
-isystem
/nix/store/i0iy3q2hzxbdgm3y5y0vzw1zk35kj6ly-libXrandr-1.5.4-dev/include
-fmacro-prefix-map=/nix/store/i0iy3q2hzxbdgm3y5y0vzw1zk35kj6ly-libXrandr-1.5.4-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libXrandr-1.5.4-dev
-isystem
/nix/store/44ij67lqaw8m0ilz3amarc6z50nh7zsm-libXrender-0.9.12-dev/include
-fmacro-prefix-map=/nix/store/44ij67lqaw8m0ilz3amarc6z50nh7zsm-libXrender-0.9.12-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libXrender-0.9.12-dev
-isystem
/nix/store/17kavdscx17hj7z9bb8wv2ywy2h8k9l4-libxml2-2.14.5-dev/include
-fmacro-prefix-map=/nix/store/17kavdscx17hj7z9bb8wv2ywy2h8k9l4-libxml2-2.14.5-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxml2-2.14.5-dev
-isystem
/nix/store/71miky6sm75ixjjz4c1k478cg3snznv7-libxslt-1.1.43-dev/include
-fmacro-prefix-map=/nix/store/71miky6sm75ixjjz4c1k478cg3snznv7-libxslt-1.1.43-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxslt-1.1.43-dev
-isystem
/nix/store/4labhpj45hysn6mk7g8xkp3fjzhh7p8g-openssl-3.5.1-dev/include
-fmacro-prefix-map=/nix/store/4labhpj45hysn6mk7g8xkp3fjzhh7p8g-openssl-3.5.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.1-dev
-isystem
/nix/store/l0p21b9yk761k3z7k98zhhwzmv76j1z7-sqlite-3.50.2-dev/include
-fmacro-prefix-map=/nix/store/l0p21b9yk761k3z7k98zhhwzmv76j1z7-sqlite-3.50.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.2-dev
-isystem
/nix/store/7920cjmcyy60wx167qdn0jp929yzila5-vulkan-headers-1.4.321.0/include
-fmacro-prefix-map=/nix/store/7920cjmcyy60wx167qdn0jp929yzila5-vulkan-headers-1.4.321.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-vulkan-headers-1.4.321.0
-isystem
/nix/store/c5d02i4vn2b9xkk1cag0msimygq1q2k9-harfbuzz-11.2.1-dev/include
-fmacro-prefix-map=/nix/store/c5d02i4vn2b9xkk1cag0msimygq1q2k9-harfbuzz-11.2.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-harfbuzz-11.2.1-dev
-isystem
/nix/store/v0p9761jibk4l4cxa56gia3ax32f5v9i-graphite2-1.3.14-dev/include
-fmacro-prefix-map=/nix/store/v0p9761jibk4l4cxa56gia3ax32f5v9i-graphite2-1.3.14-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-graphite2-1.3.14-dev
-isystem
/nix/store/5533x5k5yb6jbkfwrgdy7jg93bqjybgk-icu4c-76.1-dev/include
-fmacro-prefix-map=/nix/store/5533x5k5yb6jbkfwrgdy7jg93bqjybgk-icu4c-76.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-icu4c-76.1-dev
-isystem
/nix/store/9pg9yf3xrlja3jcwy3xycqqs659v58x8-libjpeg-turbo-3.1.1-dev/include
-fmacro-prefix-map=/nix/store/9pg9yf3xrlja3jcwy3xycqqs659v58x8-libjpeg-turbo-3.1.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libjpeg-turbo-3.1.1-dev
-isystem
/nix/store/7765ibfqrbfijdyckw5cc9kid3z467wq-libpng-apng-1.6.49-dev/include
-fmacro-prefix-map=/nix/store/7765ibfqrbfijdyckw5cc9kid3z467wq-libpng-apng-1.6.49-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libpng-apng-1.6.49-dev
-isystem
/nix/store/326az4fcb9iv0zc3l869z4vvfi1jhm9q-pcre2-10.44-dev/include
-fmacro-prefix-map=/nix/store/326az4fcb9iv0zc3l869z4vvfi1jhm9q-pcre2-10.44-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pcre2-10.44-dev
-isystem
/nix/store/jsc5x0p30ggcbfggwxwxxvxkzrgqv00a-zstd-1.5.7-dev/include
-fmacro-prefix-map=/nix/store/jsc5x0p30ggcbfggwxwxxvxkzrgqv00a-zstd-1.5.7-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7-dev
-isystem
/nix/store/2dwzlp3pwpdsd3ynldddjjbp1fpz1225-libb2-0.98.1/include
-fmacro-prefix-map=/nix/store/2dwzlp3pwpdsd3ynldddjjbp1fpz1225-libb2-0.98.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libb2-0.98.1
-isystem
/nix/store/dxf7xvyjb5d63mnzxqkhpmsph239akrh-md4c-0.5.2-dev/include
-fmacro-prefix-map=/nix/store/dxf7xvyjb5d63mnzxqkhpmsph239akrh-md4c-0.5.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-md4c-0.5.2-dev
-isystem
/nix/store/4vm7cnidj6ncph79px1pibc3c20ncs46-double-conversion-3.3.1/include
-fmacro-prefix-map=/nix/store/4vm7cnidj6ncph79px1pibc3c20ncs46-double-conversion-3.3.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-double-conversion-3.3.1
-isystem
/nix/store/rh7g73x0gdmz517b777d1k5bjkmh0s53-libproxy-0.5.10-dev/include
-fmacro-prefix-map=/nix/store/rh7g73x0gdmz517b777d1k5bjkmh0s53-libproxy-0.5.10-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libproxy-0.5.10-dev
-isystem
/nix/store/i754fd16n6prmshyrzrhpx45g3gph09w-dbus-1.14.10-dev/include
-fmacro-prefix-map=/nix/store/i754fd16n6prmshyrzrhpx45g3gph09w-dbus-1.14.10-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-dbus-1.14.10-dev
-isystem
/nix/store/hqjhyz8l5jj08rrsaszningxmw7zs2vg-expat-2.7.1-dev/include
-fmacro-prefix-map=/nix/store/hqjhyz8l5jj08rrsaszningxmw7zs2vg-expat-2.7.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1-dev
-isystem
/nix/store/47sx4wr58lkbra86vcsick31d212rpsj-glib-2.84.3-dev/include
-fmacro-prefix-map=/nix/store/47sx4wr58lkbra86vcsick31d212rpsj-glib-2.84.3-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glib-2.84.3-dev
-isystem
/nix/store/3a97jy4qx4206iggw4ij8n3km0s081q3-libffi-3.5.1-dev/include
-fmacro-prefix-map=/nix/store/3a97jy4qx4206iggw4ij8n3km0s081q3-libffi-3.5.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.1-dev
-isystem
/nix/store/4favp7y6m4k51r2b7pni80awxp7dx4ml-gettext-0.25.1/include
-fmacro-prefix-map=/nix/store/4favp7y6m4k51r2b7pni80awxp7dx4ml-gettext-0.25.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gettext-0.25.1
-isystem
/nix/store/bdm9diadhii10l7mjd28ib8gyivpdd1m-glibc-iconv-2.40/include
-fmacro-prefix-map=/nix/store/bdm9diadhii10l7mjd28ib8gyivpdd1m-glibc-iconv-2.40=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-iconv-2.40
-isystem
/nix/store/bwj3imr13mspasksrn9qjy2bshi2mswb-unixODBC-2.3.12/include
-fmacro-prefix-map=/nix/store/bwj3imr13mspasksrn9qjy2bshi2mswb-unixODBC-2.3.12=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-unixODBC-2.3.12
-isystem
/nix/store/hdy44yx12pqynlaavj2xfxvihjd3fjva-systemd-257.7-dev/include
-fmacro-prefix-map=/nix/store/hdy44yx12pqynlaavj2xfxvihjd3fjva-systemd-257.7-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-systemd-257.7-dev
-isystem
/nix/store/g0whi9sxifl8nz08yh34kcpv014bz8a6-util-linux-2.41.1-dev/include
-fmacro-prefix-map=/nix/store/g0whi9sxifl8nz08yh34kcpv014bz8a6-util-linux-2.41.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-2.41.1-dev
-isystem
/nix/store/6cr7kqm6bh15p4cnsczybgjqk82hqfw9-mtdev-1.1.7/include
-fmacro-prefix-map=/nix/store/6cr7kqm6bh15p4cnsczybgjqk82hqfw9-mtdev-1.1.7=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mtdev-1.1.7
-isystem
/nix/store/vhz932s1qiv18apsrfnyh10xlmb616sa-lksctp-tools-1.0.21/include
-fmacro-prefix-map=/nix/store/vhz932s1qiv18apsrfnyh10xlmb616sa-lksctp-tools-1.0.21=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-lksctp-tools-1.0.21
-isystem
/nix/store/6xz7vh20nzp65ajdj3g4l6fw83vfv2pk-libselinux-3.8.1-dev/include
-fmacro-prefix-map=/nix/store/6xz7vh20nzp65ajdj3g4l6fw83vfv2pk-libselinux-3.8.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libselinux-3.8.1-dev
-isystem
/nix/store/l5wzgab0dn5wks56x4gxclpn9s8xsahz-libsepol-3.8.1-dev/include
-fmacro-prefix-map=/nix/store/l5wzgab0dn5wks56x4gxclpn9s8xsahz-libsepol-3.8.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsepol-3.8.1-dev
-isystem
/nix/store/00zinc9cd6pdxwd20hyhvnclsvy1jngi-lttng-ust-2.14.0-dev/include
-fmacro-prefix-map=/nix/store/00zinc9cd6pdxwd20hyhvnclsvy1jngi-lttng-ust-2.14.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-lttng-ust-2.14.0-dev
-isystem
/nix/store/yajw3n3pqarcbhp6vckgg3225jmkc29l-liburcu-0.15.3-dev/include
-fmacro-prefix-map=/nix/store/yajw3n3pqarcbhp6vckgg3225jmkc29l-liburcu-0.15.3-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-liburcu-0.15.3-dev
-isystem
/nix/store/zfp7vy5iqynfwyxsmwqxlg53852bvyrq-libthai-0.1.29-dev/include
-fmacro-prefix-map=/nix/store/zfp7vy5iqynfwyxsmwqxlg53852bvyrq-libthai-0.1.29-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libthai-0.1.29-dev
-isystem
/nix/store/ig8sm4d5djsvfl8rmrnapw70kblx7f6q-libdatrie-2019-12-20-dev/include
-fmacro-prefix-map=/nix/store/ig8sm4d5djsvfl8rmrnapw70kblx7f6q-libdatrie-2019-12-20-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libdatrie-2019-12-20-dev
-isystem
/nix/store/h46k960na56w5nqz9z0yc898p92glwnn-systemd-minimal-libs-257.7-dev/include
-fmacro-prefix-map=/nix/store/h46k960na56w5nqz9z0yc898p92glwnn-systemd-minimal-libs-257.7-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-systemd-minimal-libs-257.7-dev
-isystem
/nix/store/8gni6fz40i42b3097l20xy30fyf51h46-fontconfig-2.16.2-dev/include
-fmacro-prefix-map=/nix/store/8gni6fz40i42b3097l20xy30fyf51h46-fontconfig-2.16.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-fontconfig-2.16.2-dev
-isystem
/nix/store/2y4v4j8xgw1zwh6hwizwspaqf7s96k7v-freetype-2.13.3-dev/include
-fmacro-prefix-map=/nix/store/2y4v4j8xgw1zwh6hwizwspaqf7s96k7v-freetype-2.13.3-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-freetype-2.13.3-dev
-isystem
/nix/store/m3wqr4w18hkk25z333yi8war97cn1hbf-bzip2-1.0.8-dev/include
-fmacro-prefix-map=/nix/store/m3wqr4w18hkk25z333yi8war97cn1hbf-bzip2-1.0.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8-dev
-isystem
/nix/store/10jld20gfbl3wmd6l8vahl2x0dy91zfm-brotli-1.1.0-dev/include
-fmacro-prefix-map=/nix/store/10jld20gfbl3wmd6l8vahl2x0dy91zfm-brotli-1.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-brotli-1.1.0-dev
-isystem
/nix/store/blspzjvwkf98x2cc241qq4vdcvdf14si-libXcomposite-0.4.6-dev/include
-fmacro-prefix-map=/nix/store/blspzjvwkf98x2cc241qq4vdcvdf14si-libXcomposite-0.4.6-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libXcomposite-0.4.6-dev
-isystem
/nix/store/lbgwplxmkyll0j9m1g8w9mv46yqrz46w-libXfixes-6.0.1-dev/include
-fmacro-prefix-map=/nix/store/lbgwplxmkyll0j9m1g8w9mv46yqrz46w-libXfixes-6.0.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libXfixes-6.0.1-dev
-isystem
/nix/store/1yls3m31qm3q09x9yk1fsg0yc0c0wdfd-libxext-1.3.6-dev/include
-fmacro-prefix-map=/nix/store/1yls3m31qm3q09x9yk1fsg0yc0c0wdfd-libxext-1.3.6-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxext-1.3.6-dev
-isystem
/nix/store/nf415gra59jiasmygynmfc877caxcik4-libxau-1.0.12-dev/include
-fmacro-prefix-map=/nix/store/nf415gra59jiasmygynmfc877caxcik4-libxau-1.0.12-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxau-1.0.12-dev
-isystem
/nix/store/nm4dr8gcxbqn2z2x4kv3i1i02r33y3mw-libXi-1.8.2-dev/include
-fmacro-prefix-map=/nix/store/nm4dr8gcxbqn2z2x4kv3i1i02r33y3mw-libXi-1.8.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libXi-1.8.2-dev
-isystem
/nix/store/hj8qnv0mqkys6n9bv4rk21kjfskyhv9j-libxkbcommon-1.10.0-dev/include
-fmacro-prefix-map=/nix/store/hj8qnv0mqkys6n9bv4rk21kjfskyhv9j-libxkbcommon-1.10.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxkbcommon-1.10.0-dev
-isystem
/nix/store/h06hp779s8lpnrl9piylvr93dyyfxma4-xcb-util-0.4.1-dev/include
-fmacro-prefix-map=/nix/store/h06hp779s8lpnrl9piylvr93dyyfxma4-xcb-util-0.4.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xcb-util-0.4.1-dev
-isystem
/nix/store/c4yrsnib3q34zybzii5m234s53icajlj-xcb-util-image-0.4.1-dev/include
-fmacro-prefix-map=/nix/store/c4yrsnib3q34zybzii5m234s53icajlj-xcb-util-image-0.4.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xcb-util-image-0.4.1-dev
-isystem
/nix/store/qdbgvd4y3l3mqwhaliixxf045zq50c2k-xcb-util-keysyms-0.4.1-dev/include
-fmacro-prefix-map=/nix/store/qdbgvd4y3l3mqwhaliixxf045zq50c2k-xcb-util-keysyms-0.4.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xcb-util-keysyms-0.4.1-dev
-isystem
/nix/store/fv5ahn5mgf14z2smd5sy24qwxm2xf150-xcb-util-renderutil-0.3.10-dev/include
-fmacro-prefix-map=/nix/store/fv5ahn5mgf14z2smd5sy24qwxm2xf150-xcb-util-renderutil-0.3.10-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xcb-util-renderutil-0.3.10-dev
-isystem
/nix/store/r6p586q1hggay5zgc4d12p203iw721h7-xcb-util-wm-0.4.2-dev/include
-fmacro-prefix-map=/nix/store/r6p586q1hggay5zgc4d12p203iw721h7-xcb-util-wm-0.4.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xcb-util-wm-0.4.2-dev
-isystem
/nix/store/rbm35kfj85l58bwbxbwmrf5ccmmx9b4x-libxdmcp-1.1.5-dev/include
-fmacro-prefix-map=/nix/store/rbm35kfj85l58bwbxbwmrf5ccmmx9b4x-libxdmcp-1.1.5-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxdmcp-1.1.5-dev
-isystem
/nix/store/8dkkwjld6k1x2hmxyhzciqq284r1j2xp-libXtst-1.2.5/include
-fmacro-prefix-map=/nix/store/8dkkwjld6k1x2hmxyhzciqq284r1j2xp-libXtst-1.2.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libXtst-1.2.5
-isystem
/nix/store/7f70yi8cxbnf7jlhc5wla3rddmafa5zb-xcb-util-cursor-0.1.5-dev/include
-fmacro-prefix-map=/nix/store/7f70yi8cxbnf7jlhc5wla3rddmafa5zb-xcb-util-cursor-0.1.5-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xcb-util-cursor-0.1.5-dev
-isystem
/nix/store/ghaa6wsmn21w3ih5snc4prrjqz604zlg-libepoxy-1.5.10-dev/include
-fmacro-prefix-map=/nix/store/ghaa6wsmn21w3ih5snc4prrjqz604zlg-libepoxy-1.5.10-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libepoxy-1.5.10-dev
-isystem
/nix/store/qpdmndw1cfqi4f05vsslia6l3lkbgqrf-cups-2.4.12-dev/include
-fmacro-prefix-map=/nix/store/qpdmndw1cfqi4f05vsslia6l3lkbgqrf-cups-2.4.12-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-cups-2.4.12-dev
-isystem
/nix/store/y7yknrrsqs07jp2ixnp7ild3pafwhv2n-gmp-with-cxx-6.3.0-dev/include
-fmacro-prefix-map=/nix/store/y7yknrrsqs07jp2ixnp7ild3pafwhv2n-gmp-with-cxx-6.3.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-with-cxx-6.3.0-dev
-isystem
/nix/store/7ld11s2is25hpnv6wbr31ssn2mkbxq0v-qtbase-6.9.1/include
-fmacro-prefix-map=/nix/store/7ld11s2is25hpnv6wbr31ssn2mkbxq0v-qtbase-6.9.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtbase-6.9.1
-isystem
/nix/store/57yhbynj2rbvxnlcg6lc9hdg84k6bk17-qtlanguageserver-6.9.1/include
-fmacro-prefix-map=/nix/store/57yhbynj2rbvxnlcg6lc9hdg84k6bk17-qtlanguageserver-6.9.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtlanguageserver-6.9.1
-isystem
/nix/store/y9bwl15807jrq482p9qgy1bm8g7sl311-qtshadertools-6.9.1/include
-fmacro-prefix-map=/nix/store/y9bwl15807jrq482p9qgy1bm8g7sl311-qtshadertools-6.9.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtshadertools-6.9.1
-isystem
/nix/store/69mfdcwg63bd98fj1n7b3ld7by28j75i-qtsvg-6.9.1/include
-fmacro-prefix-map=/nix/store/69mfdcwg63bd98fj1n7b3ld7by28j75i-qtsvg-6.9.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtsvg-6.9.1
-isystem
/nix/store/009xsiansam2fgnvyvi2kvrsmnzkcvww-qtdeclarative-6.9.1/include
-fmacro-prefix-map=/nix/store/009xsiansam2fgnvyvi2kvrsmnzkcvww-qtdeclarative-6.9.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-qtdeclarative-6.9.1-std=c++20
-D_M_ARM_64=1
-isystem/build/source/ThunkLibs/HostLibs/../include
-isystem/build/source/External/Vulkan-Headers/include/
```
TL;DR `$NIX_CFLAGS_COMPILE` should be replaced with the actual minimal flags required for compiling instead of all the flags for compiling all of FEX
