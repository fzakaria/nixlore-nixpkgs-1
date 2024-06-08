From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sat, 08 Jun 2024 22:21:09 +0000
Message-ID: <317737.rc1632121214@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1631812938@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1631812938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1632121214
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,8 +1,83 @@
> [...]
> +
> +-#ifdef HAVE_RTLD_NOLOAD
> ++#if defined(__APPLE__)
> ++  {
> ++    /* Use Darwin’s dyld APIs to check the loaded images for one that matches
> ++     * since `dlopen` won’t find a match with just a bare soname. */
> ++    for (uint32_t idx = 0, count = _dyld_image_count(); idx < count; ++idx) {
> ++      const gchar* image_path = _dyld_get_image_name(idx);

> See the latest force push. I’m pretty sure that’s a long-standing glib bug with `g_module_open` on Darwin. I included a fix for that and cleaned up the probing. Darwin now loads libsoup without issue regardless of the order of folders specified on `GST_PLUGIN_PATH`. Notice how it uses libsoup2 when gst-plugins-bad is first and libsoup3 (with `RTLD_LOCAL`) when gst-plugins-good is first.

was it crashing / giving an error when using 0 rather than `RTLD_LOCAL`? i'm not clear what's happening with gst-inspect, why does it load so many things?  on linux i looked at the loaded modules `pldd` when gst-play is streaming

pldd `pgrep gst-play`|sort
```
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/bin/gst-play-1.0
linux-vdso.so.1
/nix/store/05n35k0p8l969kfskxqhbqhy8il3a3cq-util-linux-minimal-2.40.1-lib/lib/libblkid.so.1
/nix/store/05n35k0p8l969kfskxqhbqhy8il3a3cq-util-linux-minimal-2.40.1-lib/lib/libmount.so.1
/nix/store/0vcrqaqf5sk158xy77mcl52374c1dlbi-keyutils-1.6.3-lib/lib/libkeyutils.so.1
/nix/store/2vqgx0si98m8c3yd2fhspmikavf3nvmd-libpsl-0.21.5/lib/libpsl.so.5
/nix/store/36kr91f8s509z2r8hqvpayw5bqyqgyzr-curl-8.7.1/lib/libcurl.so.4
/nix/store/5frkz5kp1p3i6wfgcjgbba38pypg4app-libselinux-3.6/lib/libselinux.so.1
/nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libcom_err.so.3
/nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libgssapi_krb5.so.2
/nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libk5crypto.so.3
/nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libkrb5.so.3
/nix/store/5pcy995yarjy7bfdswgkfggbzg48dlq0-libkrb5-1.21.2/lib/libkrb5support.so.0
/nix/store/5rplqz6dwgfhrfazyr4bv45j14iddzlb-orc-0.4.38/lib/liborc-0.4.so.0
/nix/store/771mz0x86qzhlphd22awf3s601mhwpkv-p11-kit-0.25.3/lib/libp11-kit.so.0
/nix/store/7i6p08gsvpblaj962h469fadlc080b7b-gst-plugins-good-1.24.2/lib/gstreamer-1.0/libgstautodetect.so
/nix/store/7i6p08gsvpblaj962h469fadlc080b7b-gst-plugins-good-1.24.2/lib/gstreamer-1.0/libgstpulseaudio.so
/nix/store/7i6p08gsvpblaj962h469fadlc080b7b-gst-plugins-good-1.24.2/lib/gstreamer-1.0/libgstsoup.so
/nix/store/7v85vgw01j852y0i1s4hgdjkda4d0561-libproxy-0.5.6/lib/libproxy/libpxbackend-1.0.so
/nix/store/7v85vgw01j852y0i1s4hgdjkda4d0561-libproxy-0.5.6/lib/libproxy.so.1
/nix/store/a1vdbxij9xn9i2qs695rlcn3jkwpldd2-flac-1.4.3/lib/libFLAC.so.12
/nix/store/bp74x3bkh8979gxz72wc9hq3jb0hdaq7-systemd-minimal-255.6/lib/libsystemd.so.0
/nix/store/by853zqacqy647v0z7l70xm77xl9ifal-zstd-1.5.6/lib/libzstd.so.1
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libglib-2.0.so.0
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgmodule-2.0.so.0
/nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgobject-2.0.so.0
/nix/store/cfgpxq64il1sfsjqbblghds82jf2a185-nettle-3.9.1/lib/libhogweed.so.6
/nix/store/cfgpxq64il1sfsjqbblghds82jf2a185-nettle-3.9.1/lib/libnettle.so.8
/nix/store/d1g6mz24zwx4pcl1wfwja6lgbf8x0m8d-libvorbis-1.3.7/lib/libvorbisenc.so.2
/nix/store/d1g6mz24zwx4pcl1wfwja6lgbf8x0m8d-libvorbis-1.3.7/lib/libvorbis.so.0
/nix/store/d857vkjzr4rf68ycyfkcpdiax6v4d3c0-libtasn1-4.19.0/lib/libtasn1.so.6
/nix/store/ds2h2v0frms447yhg9cgyk78mrp5240a-libmpg123-1.32.6/lib/libmpg123.so.0
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0/libgstaudioconvert.so
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0/libgstaudioresample.so
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0/libgstogg.so
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0/libgstopus.so
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0/libgstplayback.so
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0/libgsttypefindfunctions.so
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0/libgstvolume.so
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/libgstaudio-1.0.so.0
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/libgstpbutils-1.0.so.0
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/libgstriff-1.0.so.0
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/libgsttag-1.0.so.0
/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/libgstvideo-1.0.so.0
/nix/store/g19314860ijffhbksw25pl2rcagk7wcx-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/g3vi60zgyjsvij7xkk6dxky1hkwh0ynd-pcre2-10.43/lib/libpcre2-8.so.0
/nix/store/gp504m4dvw5k2pdx6pccf1km79fkcwgf-openssl-3.0.13/lib/libcrypto.so.3
/nix/store/gp504m4dvw5k2pdx6pccf1km79fkcwgf-openssl-3.0.13/lib/libssl.so.3
/nix/store/ha8i7q6xf4794idzrzh35vsycb5lmjzn-libpulseaudio-17.0/lib/libpulse.so.0
/nix/store/ha8i7q6xf4794idzrzh35vsycb5lmjzn-libpulseaudio-17.0/lib/pulseaudio/libpulsecommon-17.0.so
/nix/store/ic63ay0py10fyryaw7345k4ps32da33w-libidn2-2.3.7/lib/libidn2.so.0
/nix/store/jd41k79l3nxq4b7b7yvc0kmcjd3lq7sa-dbus-1.14.10-lib/lib/libdbus-1.so.3
/nix/store/jpjmh2325b6k3svvsmhj57wqlph9srdx-brotli-1.1.0-lib/lib/libbrotlicommon.so.1
/nix/store/jpjmh2325b6k3svvsmhj57wqlph9srdx-brotli-1.1.0-lib/lib/libbrotlidec.so.1
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libdl.so.2
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libmvec.so.1
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libpthread.so.0
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libresolv.so.2
/nix/store/kbg5m7fyi1w23fyfmxjhhzcbd577rpg0-libffi-3.4.6/lib/libffi.so.8
/nix/store/kw1nc4sg6hp550z8g8pdjb3d3ixz4m3l-nghttp2-1.61.0-lib/lib/libnghttp2.so.14
/nix/store/l738rl0x75xhna5qy2g2nww6i8nwzacf-lame-3.100-lib/lib/libmp3lame.so.0
/nix/store/lfpszg9pqbl4g5gwif16kq5sshv1qcd2-libogg-1.3.5/lib/libogg.so.0
/nix/store/lphbn1va4i43fj7f3m9xskf9y86khzf3-xz-5.4.6/lib/liblzma.so.5
/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib/libz.so.1
/nix/store/mxg79hhk4dgv0lnifhj6k9jgk7xrkcsd-libopus-1.5.2/lib/libopus.so.0
/nix/store/n90qk04jw71dk42g7c1ifwdswmbpm3ml-gstreamer-1.24.2/lib/gstreamer-1.0/libgstcoreelements.so
/nix/store/n90qk04jw71dk42g7c1ifwdswmbpm3ml-gstreamer-1.24.2/lib/libgstbase-1.0.so.0
/nix/store/n90qk04jw71dk42g7c1ifwdswmbpm3ml-gstreamer-1.24.2/lib/libgstreamer-1.0.so.0
/nix/store/npb9hyshsbnfwx89jfa1ykrb18ncmw7s-libsoup-3.4.4/lib/libsoup-3.0.so.0
/nix/store/r20kl3djvc3r5w5a0gwy4d896mn6b22a-elfutils-0.191/lib/libdw.so.1
/nix/store/r20kl3djvc3r5w5a0gwy4d896mn6b22a-elfutils-0.191/lib/libelf.so.1
/nix/store/r2jjxkphbxfyrawn8qvyc6r2wrkyvjwn-libunwind-1.8.1/lib/libunwind.so.8
/nix/store/rv8x9609d5nh5z8v7v9gmhy6z1wnrhkk-libsndfile-1.2.2/lib/libsndfile.so.1
/nix/store/rx6nkd40819acppajq29g1hxa4d9r35f-gmp-with-cxx-6.3.0/lib/libgmp.so.10
/nix/store/ryp6f4v7xfcjsdrwn9dy7ppz2ida360l-glib-networking-2.80.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/ryp6f4v7xfcjsdrwn9dy7ppz2ida360l-glib-networking-2.80.0/lib/gio/modules/libgiognutls.so
/nix/store/ryp6f4v7xfcjsdrwn9dy7ppz2ida360l-glib-networking-2.80.0/lib/gio/modules/libgiolibproxy.so
/nix/store/vrqy1mn0nw6g6y0w22gipbspknnwr9q5-libssh2-1.11.0/lib/libssh2.so.1
/nix/store/wf7w1vbis4fphasyn4z3vad6336rxc64-gnutls-3.8.5/lib/libgnutls.so.30
/nix/store/wxhfv9zglm74a05k54n34pxnsz6g7r7w-duktape-2.7.0/lib/libduktape.so.207
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1
/nix/store/xwcf1rw3ackqp2vxms9myf9jq2ny6ynv-bzip2-1.0.8/lib/libbz2.so.1
/nix/store/y5p181lnbh8rrwd3ljp83k0cn3xklyk2-sqlite-3.45.3/lib/libsqlite3.so.0
/nix/store/yfp7dr8m7zi7kxk49wd714gwvhb105hf-libunistring-1.1/lib/libunistring.so.5
/nix/store/yvhyhcfhc98wm86pw4ygk5jdr804iwrw-libcap-2.69-lib/lib/libcap.so.2
```
make-wrapper
```
makeCWrapper '/nix/store/9sq9438rcks6z82ih4ixl0swjr3waj67-gstreamer-env/bin/.gst-play-1.0-wrapped' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/g19314860ijffhbksw25pl2rcagk7wcx-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/ryp6f4v7xfcjsdrwn9dy7ppz2ida360l-glib-networking-2.80.0/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/g19314860ijffhbksw25pl2rcagk7wcx-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/ryp6f4v7xfcjsdrwn9dy7ppz2ida360l-glib-networking-2.80.0/lib/gio/modules' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/9sq9438rcks6z82ih4ixl0swjr3waj67-gstreamer-env/share' \
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/n90qk04jw71dk42g7c1ifwdswmbpm3ml-gstreamer-1.24.2/lib/gstreamer-1.0:/nix/store/fjqvwg4hxszzna6znkran8zqcj3h6a6a-gst-plugins-base-1.24.2/lib/gstreamer-1.0:/nix/store/v6l1g6q0jf726b92c6jq1wm408ga5wdb-gst-plugins-bad-1.24.2/lib/gstreamer-1.0:/nix/store/rdxfllwr6ls191lwxn0y7yh07v769k4x-gst-rtsp-server-1.24.2/lib/gstreamer-1.0:/nix/store/g78hf1fsrw74bxna1p1djb8xbw0a8jvq-gst-devtools-1.24.2/lib/gstreamer-1.0:/nix/store/xicyhvid38bfq5n43cb7j8xarpvqhnkn-gst-editing-services-1.24.2/lib/gstreamer-1.0:/nix/store/8pdhws5vkgzvyzs9idmjxls51lyaabg8-gst-libav-1.24.2/lib/gstreamer-1.0:/nix/store/7i6p08gsvpblaj962h469fadlc080b7b-gst-plugins-good-1.24.2/lib/gstreamer-1.0:/nix/store/2799bnwagv54mh12fsvk4q5ij4fbys78-gst-plugins-rs-0.12.4/lib/gstreamer-1.0:/nix/store/yghx4yqip2nn69r81fj07x5wcagjrnsg-gst-plugins-ugly-1.24.2/lib/gstreamer-1.0:/nix/store/v62vssssnrizyr861y994jfrn7r7s7kw-gst-plugins-viperfx-unstable-2020-9-20/lib/gstreamer-1.0:/nix/store/ncfq5fyddc2nb5mldvj9hw4lc1mafd73-gstreamer-vaapi-1.24.2/lib/gstreamer-1.0'
```
