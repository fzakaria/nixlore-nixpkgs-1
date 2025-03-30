From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Sun, 30 Mar 2025 20:10:48 +0000
Message-ID: <392984.c2764725554@nixpkgs.nixlore.dev>
In-Reply-To: <392984@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#issuecomment-2764725554
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble compiling the package locally:
```
   Compiling gdk4-x11-sys v0.9.6
   Compiling gstreamer-audio-sys v0.23.5
   Compiling zvariant v5.4.0
   Compiling spice-client-glib-sys v0.5.0
   Compiling freerdp2-sys v0.2.0 (https://github.com/elmarco/freerdp-rs.git#040960f2)
   Compiling usbredirparser v0.4.1
   Compiling gvnc-sys v0.5.0
   Compiling vte4-sys v0.8.0
   Compiling usbredirhost v0.4.1
error: failed to run custom build command for `freerdp2-sys v0.2.0 (https://github.com/elmarco/freerdp-rs.git#040960f2)`

Caused by:
  process didn't exit successfully: `/build/source/build/src/release/build/freerdp2-sys-3db9a46fcd02cc4f/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=/build/cargo-deps-vendor/freerdp2-sys-0.2.0/Cargo.toml
  cargo:rerun-if-env-changed=FREERDP_CLIENT2_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread 'main' panicked at /build/cargo-deps-vendor/freerdp2-sys-0.2.0/build.rs:2:40:
  called `Result::unwrap()` on an `Err` value: PkgConfig(
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/q2kq73njmjzh97n2j72wzfygmhshglfc-glib-2.82.5-dev/lib/pkgconfig:/nix/store/h1ryid6kgb2s8nbghn4wg750z5jl27nk-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/7vf76fscw4v7h90pb8ai2mrs0bgk5qli-libffi-3.4.6-dev/lib/pkgconfig:/nix/store/j8w09qk0waaiirlpr11as2ykq9n10vsj-gtk4-4.16.12-dev/lib/pkgconfig:/nix/store/kb0z5xw7fg5aic8zcmz1vvwwj7kzzdbf-cairo-1.18.2-dev/lib/pkgconfig:/nix/store/nziailpyy0d90vq5pi1kckbxzvjcg5ng-fontconfig-2.16.0-dev/lib/pkgconfig:/nix/store/2dgzl64w68mglcn6mi82rnvk37df33qz-freetype-2.13.3-dev/lib/pkgconfig:/nix/store/la7r5fbm42lphf71znlk900mj25x57m6-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/3yscaaha27gnrvch82lck0a11wjr1z3y-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/0z4cz1mfpwbs7k1zikfimaq80hcpn103-libpng-apng-1.6.46-dev/lib/pkgconfig:/nix/store/cdzad6l9xgbf5gkhn1si3c1g11427ivl-pixman-0.44.2/lib/pkgconfig:/nix/store/kcrf1d714ly9s7bppjrnj7smngy900ls-libXext-1.3.6-dev/lib/pkgconfig:/nix/store/i8vqy9y74dxnxyc9636db5kxmbs0ckvf-xorgproto-2024.1/share/pkgconfig:/nix/store/gg1rd4m2bfw1bw609rjqzkg85pwx4hbi-libXau-1.0.12-dev/lib/pkgconfig:/nix/store/cz5gva0jndn2273p2b23ad3n34rwgfha-libXrender-0.9.12-dev/lib/pkgconfig:/nix/store/4lk7dvwsii9dcp11bxqbigj6549avnqy-libX11-1.8.12-dev/lib/pkgconfig:/nix/store/0c6hy7ih8hgx070k0jric3rabwc68nj6-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/mn3bczq5y6bxnbhpfr8ckplqyl891vcg-gdk-pixbuf-2.42.12-dev/lib/pkgconfig:/nix/store/9y5xsmzwc1mllapsy2ni5xq4vv2adqb6-libtiff-4.7.0-dev/lib/pkgconfig:/nix/store/k2wh2kgwc0hjm5j30bpdi7p3z9vs8b99-libdeflate-1.23/lib/pkgconfig:/nix/store/d8z67z9by0ny2rxy8np38irn9xvym2ma-libjpeg-turbo-3.0.4-dev/lib/pkgconfig:/nix/store/dr4yq68w26y50qs64vbzzkxgggrhddj2-libwebp-1.5.0/lib/pkgconfig:/nix/store/7ib5nc55hr3f3j3lpyhismw4cixrka2h-xz-5.6.4-dev/lib/pkgconfig:/nix/store/fl5grbix1q35xw27wcq2wfnchlczwbyf-zstd-1.5.6-dev/lib/pkgconfig:/nix/store/nms88vi39q5smcsfb63yv3dcd2npgxd3-graphene-1.10.8-dev/lib/pkgconfig:/nix/store/g91r9lwgahm8l5n9wbxb5l7988i517zb-pango-1.56.1-dev/lib/pkgconfig:/nix/store/r5iajf7yh32jw3c0hmnw0iwyx5lxhky0-harfbuzz-10.2.0-dev/lib/pkgconfig:/nix/store/dndbdhdcfay4z1zh49q3nzrhgj27van2-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/611bplx5gqw9kjb7ppdpar3la9kmk9s3-libXft-2.3.8-dev/lib/pkgconfig:/nix/store/vvhpl4fklia6pvzvk47px2az59wqv58j-wayland-1.23.1-dev/lib/pkgconfig:/nix/store/wz8133gqsii1px23ygjd77djwpfnz4ia-vulkan-loader-1.4.304.0-dev/lib/pkgconfig:/nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1/share/pkgconfig:/nix/store/7hx3fxm529plg77lrlvsa15p6830m45x-appstream-1.0.4-dev/lib/pkgconfig:/nix/store/wblxy0f4hm8h5xfx9b42v64pkzq4xwab-appstream-glib-0.8.2-dev/lib/pkgconfig:/nix/store/9f46yl4slh6wzmlcig6f7pmnrjnmzd12-librsvg-2.59.2-dev/lib/pkgconfig:/nix/store/ii3177c43lakdg5wf8qw8ykwsg8cx49j-blueprint-compiler-0.16.0/share/pkgconfig:/nix/store/94ipscx0y220cadk1qhsm389lx49mpq8-gobject-introspection-wrapped-1.82.0-dev/lib/pkgconfig:/nix/store/mk0bfbm0lawvgg84d6w6lyr2vl6cpjwh-libxml2-2.13.6-dev/lib/pkgconfig:/nix/store/bj64bwiafflw2zr64akkv9kf4y9nvm78-freerdp-3.14.1/lib/pkgconfig:/nix/store/pbl8whvnps6cbmx0zlhn4m25sl2vim63-spice-protocol-0.14.4/lib/pkgconfig:/nix/store/pbl8whvnps6cbmx0zlhn4m25sl2vim63-spice-protocol-0.14.4/share/pkgconfig:/nix/store/zhinr76n73jmzdr25m3kwpih816q711d-spice-gtk-0.42-dev/lib/pkgconfig:/nix/store/57f9rpbfnji59cqmqlfx5qs93lpkzsm1-usbredir-0.15.0-dev/lib/pkgconfig:/nix/store/zfvmn303zrb9wjfgnv12fs0i7dbf3rxb-libusb-1.0.27-dev/lib/pkgconfig:/nix/store/df5h39jvnph0xmkmwgnqglkhszypl1d3-systemd-minimal-libs-257.3-dev/lib/pkgconfig:/nix/store/df5h39jvnph0xmkmwgnqglkhszypl1d3-systemd-minimal-libs-257.3-dev/share/pkgconfig:/nix/store/l2s4x5r5applgcn6iadilq5h3pcgy5vx-libepoxy-1.5.10-dev/lib/pkgconfig:/nix/store/s38jf0la3gdx1v2gr6317fjc2czlhf2q-libglvnd-1.7.0-dev/lib/pkgconfig:/nix/store/ak8zw9vzaradp09j6bc4sazvl63yz2ah-openssl-3.4.1-dev/lib/pkgconfig:/nix/store/b5hd3376j1h4yj3akvhc3b7r15h986kg-vte-0.78.4-dev/lib/pkgconfig:/nix/store/zcajckzazw62q9bnn3gdnbknq19mbacw-gtk-vnc-1.5.0-dev/lib/pkgconfig:/nix/store/0fhvlc4irb1i5rkrvsv68qi6swyfmxn0-gobject-introspection-1.82.0-dev/lib/pkgconfig:/nix/store/5jbsdklmyf8d0mxnn3lip1kc0y86ydsy-libadwaita-1.6.4-dev/lib/pkgconfig:/nix/store/qzqq0vjrvj5lwg9gyi8jr8b2jdr0nfhp-libvirt-11.0.0/lib/pkgconfig:/nix/store/rin3jm5v8q5zxjxih4rx9gmfam2awf9n-xdg-desktop-portal-1.20.0/share/pkgconfig:/nix/store/xmn4jy0pzdpkka31mchp3cn4jdnnb460-gstreamer-1.24.10-dev/lib/pkgconfig:/nix/store/vkspzxljiz55ghpycp0ybzlkwiij686y-gst-plugins-base-1.24.10-dev/lib/pkgconfig:/nix/store/23ppmr3g8h42w1vs094kryprmm3byinv-libdrm-2.4.124-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags freerdp-client2 'freerdp-client2 >= 2.4'

  The system library `freerdp-client2` required by crate `freerdp2-sys` was not found.
  The file `freerdp-client2.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/q2kq73njmjzh97n2j72wzfygmhshglfc-glib-2.82.5-dev/lib/pkgconfig
      - /nix/store/h1ryid6kgb2s8nbghn4wg750z5jl27nk-zlib-1.3.1-dev/lib/pkgconfig
      - /nix/store/7vf76fscw4v7h90pb8ai2mrs0bgk5qli-libffi-3.4.6-dev/lib/pkgconfig
      - /nix/store/j8w09qk0waaiirlpr11as2ykq9n10vsj-gtk4-4.16.12-dev/lib/pkgconfig
      - /nix/store/kb0z5xw7fg5aic8zcmz1vvwwj7kzzdbf-cairo-1.18.2-dev/lib/pkgconfig
      - /nix/store/nziailpyy0d90vq5pi1kckbxzvjcg5ng-fontconfig-2.16.0-dev/lib/pkgconfig
      - /nix/store/2dgzl64w68mglcn6mi82rnvk37df33qz-freetype-2.13.3-dev/lib/pkgconfig
      - /nix/store/la7r5fbm42lphf71znlk900mj25x57m6-bzip2-1.0.8-dev/lib/pkgconfig
      - /nix/store/3yscaaha27gnrvch82lck0a11wjr1z3y-brotli-1.1.0-dev/lib/pkgconfig
      - /nix/store/0z4cz1mfpwbs7k1zikfimaq80hcpn103-libpng-apng-1.6.46-dev/lib/pkgconfig
      - /nix/store/cdzad6l9xgbf5gkhn1si3c1g11427ivl-pixman-0.44.2/lib/pkgconfig
      - /nix/store/kcrf1d714ly9s7bppjrnj7smngy900ls-libXext-1.3.6-dev/lib/pkgconfig
      - /nix/store/i8vqy9y74dxnxyc9636db5kxmbs0ckvf-xorgproto-2024.1/share/pkgconfig
      - /nix/store/gg1rd4m2bfw1bw609rjqzkg85pwx4hbi-libXau-1.0.12-dev/lib/pkgconfig
      - /nix/store/cz5gva0jndn2273p2b23ad3n34rwgfha-libXrender-0.9.12-dev/lib/pkgconfig
      - /nix/store/4lk7dvwsii9dcp11bxqbigj6549avnqy-libX11-1.8.12-dev/lib/pkgconfig
      - /nix/store/0c6hy7ih8hgx070k0jric3rabwc68nj6-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/mn3bczq5y6bxnbhpfr8ckplqyl891vcg-gdk-pixbuf-2.42.12-dev/lib/pkgconfig
      - /nix/store/9y5xsmzwc1mllapsy2ni5xq4vv2adqb6-libtiff-4.7.0-dev/lib/pkgconfig
      - /nix/store/k2wh2kgwc0hjm5j30bpdi7p3z9vs8b99-libdeflate-1.23/lib/pkgconfig
      - /nix/store/d8z67z9by0ny2rxy8np38irn9xvym2ma-libjpeg-turbo-3.0.4-dev/lib/pkgconfig
      - /nix/store/dr4yq68w26y50qs64vbzzkxgggrhddj2-libwebp-1.5.0/lib/pkgconfig
      - /nix/store/7ib5nc55hr3f3j3lpyhismw4cixrka2h-xz-5.6.4-dev/lib/pkgconfig
      - /nix/store/fl5grbix1q35xw27wcq2wfnchlczwbyf-zstd-1.5.6-dev/lib/pkgconfig
      - /nix/store/nms88vi39q5smcsfb63yv3dcd2npgxd3-graphene-1.10.8-dev/lib/pkgconfig
      - /nix/store/g91r9lwgahm8l5n9wbxb5l7988i517zb-pango-1.56.1-dev/lib/pkgconfig
      - /nix/store/r5iajf7yh32jw3c0hmnw0iwyx5lxhky0-harfbuzz-10.2.0-dev/lib/pkgconfig
      - /nix/store/dndbdhdcfay4z1zh49q3nzrhgj27van2-graphite2-1.3.14-dev/lib/pkgconfig
      - /nix/store/611bplx5gqw9kjb7ppdpar3la9kmk9s3-libXft-2.3.8-dev/lib/pkgconfig
      - /nix/store/vvhpl4fklia6pvzvk47px2az59wqv58j-wayland-1.23.1-dev/lib/pkgconfig
      - /nix/store/wz8133gqsii1px23ygjd77djwpfnz4ia-vulkan-loader-1.4.304.0-dev/lib/pkgconfig
      - /nix/store/lp1n3fdfisbzvdgvmk7jk7xivl8hg2n5-gsettings-desktop-schemas-47.1/share/pkgconfig
      - /nix/store/7hx3fxm529plg77lrlvsa15p6830m45x-appstream-1.0.4-dev/lib/pkgconfig
      - /nix/store/wblxy0f4hm8h5xfx9b42v64pkzq4xwab-appstream-glib-0.8.2-dev/lib/pkgconfig
      - /nix/store/9f46yl4slh6wzmlcig6f7pmnrjnmzd12-librsvg-2.59.2-dev/lib/pkgconfig
      - /nix/store/ii3177c43lakdg5wf8qw8ykwsg8cx49j-blueprint-compiler-0.16.0/share/pkgconfig
      - /nix/store/94ipscx0y220cadk1qhsm389lx49mpq8-gobject-introspection-wrapped-1.82.0-dev/lib/pkgconfig
      - /nix/store/mk0bfbm0lawvgg84d6w6lyr2vl6cpjwh-libxml2-2.13.6-dev/lib/pkgconfig
      - /nix/store/bj64bwiafflw2zr64akkv9kf4y9nvm78-freerdp-3.14.1/lib/pkgconfig
      - /nix/store/pbl8whvnps6cbmx0zlhn4m25sl2vim63-spice-protocol-0.14.4/lib/pkgconfig
      - /nix/store/pbl8whvnps6cbmx0zlhn4m25sl2vim63-spice-protocol-0.14.4/share/pkgconfig
      - /nix/store/zhinr76n73jmzdr25m3kwpih816q711d-spice-gtk-0.42-dev/lib/pkgconfig
      - /nix/store/57f9rpbfnji59cqmqlfx5qs93lpkzsm1-usbredir-0.15.0-dev/lib/pkgconfig
      - /nix/store/zfvmn303zrb9wjfgnv12fs0i7dbf3rxb-libusb-1.0.27-dev/lib/pkgconfig
      - /nix/store/df5h39jvnph0xmkmwgnqglkhszypl1d3-systemd-minimal-libs-257.3-dev/lib/pkgconfig
      - /nix/store/df5h39jvnph0xmkmwgnqglkhszypl1d3-systemd-minimal-libs-257.3-dev/share/pkgconfig
      - /nix/store/l2s4x5r5applgcn6iadilq5h3pcgy5vx-libepoxy-1.5.10-dev/lib/pkgconfig
      - /nix/store/s38jf0la3gdx1v2gr6317fjc2czlhf2q-libglvnd-1.7.0-dev/lib/pkgconfig
      - /nix/store/ak8zw9vzaradp09j6bc4sazvl63yz2ah-openssl-3.4.1-dev/lib/pkgconfig
      - /nix/store/b5hd3376j1h4yj3akvhc3b7r15h986kg-vte-0.78.4-dev/lib/pkgconfig
      - /nix/store/zcajckzazw62q9bnn3gdnbknq19mbacw-gtk-vnc-1.5.0-dev/lib/pkgconfig
      - /nix/store/0fhvlc4irb1i5rkrvsv68qi6swyfmxn0-gobject-introspection-1.82.0-dev/lib/pkgconfig
      - /nix/store/5jbsdklmyf8d0mxnn3lip1kc0y86ydsy-libadwaita-1.6.4-dev/lib/pkgconfig
      - /nix/store/qzqq0vjrvj5lwg9gyi8jr8b2jdr0nfhp-libvirt-11.0.0/lib/pkgconfig
      - /nix/store/rin3jm5v8q5zxjxih4rx9gmfam2awf9n-xdg-desktop-portal-1.20.0/share/pkgconfig
      - /nix/store/xmn4jy0pzdpkka31mchp3cn4jdnnb460-gstreamer-1.24.10-dev/lib/pkgconfig
      - /nix/store/vkspzxljiz55ghpycp0ybzlkwiij686y-gst-plugins-base-1.24.10-dev/lib/pkgconfig
      - /nix/store/23ppmr3g8h42w1vs094kryprmm3byinv-libdrm-2.4.124-dev/lib/pkgconfig

  HINT: you may need to install a package such as freerdp-client2, freerdp-client2-dev or freerdp-client2-devel.
  )
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
FAILED: src/de.capypara.FieldMonitor 
/nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/8i5d4566h0igajqvznsnflz4h0maacws-cargo-1.85.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release --features prod && cp src/release/field-monitor src/de.capypara.FieldMonitor
ninja: build stopped: subcommand failed.
```
