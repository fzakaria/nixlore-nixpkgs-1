From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Thu, 12 Jun 2025 10:20:49 +0000
Message-ID: <415275.c2966034976@nixpkgs.nixlore.dev>
In-Reply-To: <415275@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#issuecomment-2966034976
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You set `CRATE_CC_NO_DEFAULTS = "1";` in the main build. Could that help here? Also, `runCommand` doesn't include anything from `stdenv`, which might not be as convenient. Hence why I added `binutils` for example, as `ar` is required, which normally is just available. Does it help if you add `iconv` to the buildinputs? You might get more missing deps after that but it would probably fix stuff.

How does `stdenv` differ on `aarch64-darwin`? What is your output of `nix-store --query --requisites $(nix-build -A stdenv --no-out-link)`? Mine on `x86_64-linux`:
```
/nix/store/m2047a1xwgblgkrnbxz0yilkaqfrbf2b-xgcc-14-20241116-libgcc
/nix/store/nj19yxkqf0iqjqn4x6dbglsvqk5bgsbs-libunistring-1.3
/nix/store/y2xxdhhjy2l5mgpm3d0rw2wxmpd61my4-libidn2-2.3.7
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66
/nix/store/xijpnhg8mg0g4lahwrxdwylpcq7249gc-zlib-1.3.1
/nix/store/1w4fcmqgqbs79y7ss4iy12xsiykcscb6-binutils-2.43.1-lib
/nix/store/6nir716w84y22fx7vhlmbya2wgvnqiij-linux-headers-6.12.7
/nix/store/nq61v7a601gjndijq5nndprkzpwz4q9g-glibc-2.40-66-bin
/nix/store/71xyq87gpb2qrwn314p0sf2n002lgd91-glibc-2.40-66-dev
/nix/store/my2h8n4jh96yq9i4mk0kr44inqnmawdx-gmp-6.3.0
/nix/store/hilqs7m26lby6kh1cbj7fcgx37aqz016-isl-0.20
/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc
/nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib
/nix/store/k5n4rvqilsilcmxkkmakm337gf7pnypf-mpfr-4.2.1
/nix/store/zi5lxnqdzbq10a32aq38yzxxbgrynf63-libmpc-1.3.1
/nix/store/2agih0y5ns3sgbviw2xhivdgg59b41g9-gcc-14-20241116
/nix/store/gd0nqxbn5nz4as2pbkkr0xb753j4b2b9-pcre2-10.44
/nix/store/40yifhx34v4g4llrdn3v2ag8w02j10fv-gnugrep-3.11
/nix/store/pn0rk0wsmkjazbz380y8xzb99n8sr07g-attr-2.5.2
/nix/store/4izi23kn57b3cw47jddzq14wcv01b5y5-acl-2.3.2
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37
/nix/store/4q2sv4sqb7y8y4pp3n9bf2aabmgqmwmy-gzip-1.13
/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
/nix/store/mcagjwp042fb77dz7drmwag2a392whil-expand-response-params
/nix/store/s40y31bdn82sj6daaxid1bn3p7la03lv-binutils-2.43.1
/nix/store/rlpanzl29s3gv3wgs5720q04rbgysl8a-gmp-with-cxx-6.3.0
/nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6
/nix/store/r8gajll0yb0c08hd734lyj3jmqav3p9a-binutils-wrapper-2.43.1
/nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116
/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh
/nix/store/qkmlj9xwg316pxsprhq1jldjc3xqvim1-xz-5.6.4
/nix/store/f246qzchy7zy00z1f42dqz9jiwcf5n7f-xz-5.6.4-bin
/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
/nix/store/hfkclq54gppdb9fshnkwfdph1safyvli-gnutar-1.35
/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh
/nix/store/hyp4b779nh5y4m48zvvhd4y3z1gm8hd5-file-5.46
/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh
/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
/nix/store/sfir8h7hag5bx9j0bhs1lmx7na3cpfhn-ed-1.21
/nix/store/lf3ln60nya8xmkymabap9i7gqj60k9py-patch-2.7.6
/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
/nix/store/nk427kbyf9l6fpfdxb8hmrq2nlkl8nfl-patchelf-0.15.0
/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
/nix/store/r2cw2amwdjwdfcdrvfbq1cj4ryi6yfs5-bzip2-1.0.8
/nix/store/pcf18502sz0b25qya2lzm5f7wy0pd7a6-bzip2-1.0.8-bin
/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh
/nix/store/w0mv8cgqp312dcnwlc6pz9v8nkjgw4lr-gnu-config-2024-01-01
/nix/store/qjb61crwqjr60mgd75z8cfx0cmjgd1i9-update-autotools-gnu-config-scripts-hook
/nix/store/r66s4mjwqi7zkqqyry5yhhv0wm5rw96a-gawk-5.3.1
/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
/nix/store/wj1c3gsiajabnq50ifxqnlv60i5rhqj7-diffutils-3.10
/nix/store/xhql0ilzbiqwnmz4z8y0phk611wynxf2-gnused-4.9
/nix/store/xq5f95pp297afc2xjgrmhmf9w631qp7m-findutils-4.10.0
/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh
/nix/store/zzgldw3dwyhzn7sw9cyq7d7k57h0yx46-gnumake-4.4.1
/nix/store/9r1nl9ksiyszy4qzzg6y2gcdkca0xmhy-stdenv-linux
```
