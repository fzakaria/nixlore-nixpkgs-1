From: "snrubthinks" <snrubthinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg_7: Segfault when encoding with libx265 codec
Date: Wed, 19 Feb 2025 00:32:59 +0000
Message-ID: <383210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383210
X-GitHub-Login: snrubthinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Segfault when attempting to encode using libx265 with `ffmpeg_7` (including base version, `full`, `headless`). `ffmpeg_6` works fine. Other video codecs like `libx264` and `libsvtav1` work properly.

### Steps to reproduce

Command used:
```
ffmpeg -i BigBuckBunny_320x180.mp4 -c:v libx265 output.mkv
```
Source video: https://download.blender.org/peach/bigbuckbunny_movies/

Applies to all videos I've tested, so probably not video specific.

### Expected behaviour

Video encodes successfully.

### Screenshots

_No response_

### Relevant log output
```console
ffmpeg output:
ffmpeg version 7.1 Copyright (c) 2000-2024 the FFmpeg developers
  built with gcc 14.2.1 (GCC) 20241116
  configuration: --disable-static --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-full-7.1 --target_os=linux --arch=x86_64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --disable-static --enable-shared --enable-pic --disable-thumb --disable-small --enable-runtime-cpudetect --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/l2g4jvssa748m5jsyf7965pq9ha8p68x-ffmpeg-full-7.1-data/share/ffmpeg --enable-ffmpeg --enable-ffplay --enable-ffprobe --bindir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-full-7.1-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-postproc --enable-swresample --enable-swscale --libdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-full-7.1-lib/lib --incdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-full-7.1-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-full-7.1-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-full-7.1-doc/share/doc/ffmpeg --enable-alsa --enable-amf --enable-libaom --enable-libaribb24 --enable-libaribcaption --enable-libass --enable-avisynth --enable-libbluray --enable-libbs2b --enable-bzlib --enable-libcaca --enable-libcdio --enable-libcelt --enable-chromaprint --enable-libcodec2 --enable-cuda --enable-cuda-llvm --disable-cuda-nvcc --enable-cuvid --enable-libdav1d --enable-libdc1394 --enable-libdrm --enable-libdvdnav --enable-libdvdread --disable-libfdk-aac --enable-ffnvcodec --enable-libflite --enable-fontconfig --enable-libfontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gnutls --enable-libgsm --enable-libharfbuzz --enable-iconv --enable-libilbc --enable-libjack --enable-libjxl --enable-libkvazaar --enable-ladspa --enable-liblc3 --disable-liblcevc-dec --enable-lcms2 --enable-lzma --disable-metal --enable-libmfx --enable-libmodplug --enable-libmp3lame --enable-libmysofa --disable-libnpp --enable-nvdec --enable-nvenc --enable-openal --enable-opencl --enable-libopencore-amrnb --enable-libopencore-amrwb --enable-opengl --enable-libopenh264 --enable-libopenjpeg --enable-libopenmpt --enable-libopus --enable-libplacebo --enable-libpulse --enable-libqrencode --enable-libquirc --enable-librav1e --enable-librist --enable-librtmp --enable-librubberband --enable-libsmbclient --enable-sdl2 --enable-libshaderc --enable-libshine --enable-libsnappy --enable-libsoxr --enable-libspeex --enable-libsrt --enable-libssh --enable-librsvg --enable-libsvtav1 --disable-libtensorflow --enable-libtheora --enable-libtwolame --enable-libv4l2 --enable-v4l2-m2m --enable-vaapi --enable-vdpau --disable-libvpl --enable-libvidstab --enable-libvmaf --enable-libvo-amrwbenc --enable-libvorbis --enable-libvpx --enable-vulkan --enable-libvvenc --enable-libwebp --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxcb --enable-libxcb-shape --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxevd --enable-libxeve --enable-xlib --enable-libxml2 --enable-libxvid --enable-libzimg --enable-zlib --enable-libzmq --enable-libzvbi --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
  libavutil      59. 39.100 / 59. 39.100
  libavcodec     61. 19.100 / 61. 19.100
  libavformat    61.  7.100 / 61.  7.100
  libavdevice    61.  3.100 / 61.  3.100
  libavfilter    10.  4.100 / 10.  4.100
  libswscale      8.  3.100 /  8.  3.100
  libswresample   5.  3.100 /  5.  3.100
  libpostproc    58.  3.100 / 58.  3.100
Input #0, mov,mp4,m4a,3gp,3g2,mj2, from 'BigBuckBunny_320x180.mp4':
  Metadata:
    major_brand     : isom
    minor_version   : 512
    compatible_brands: mp41
    creation_time   : 1970-01-01T00:00:00.000000Z
    title           : Big Buck Bunny
    artist          : Blender Foundation
    composer        : Blender Foundation
    date            : 2008
    encoder         : Lavf52.14.0
  Duration: 00:09:56.46, start: 0.000000, bitrate: 867 kb/s
  Stream #0:0[0x1](und): Video: h264 (Constrained Baseline) (avc1 / 0x31637661), yuv420p(progressive), 320x180 [SAR 1:1 DAR 16:9], 702 kb/s, 24 fps, 24 tbr, 24 tbn (default)
      Metadata:
        creation_time   : 1970-01-01T00:00:00.000000Z
        handler_name    : VideoHandler
        vendor_id       : [0][0][0][0]
  Stream #0:1[0x2](und): Audio: aac (LC) (mp4a / 0x6134706D), 48000 Hz, stereo, fltp, 159 kb/s (default)
      Metadata:
        creation_time   : 1970-01-01T00:00:00.000000Z
        handler_name    : SoundHandler
        vendor_id       : [0][0][0][0]
Stream mapping:
  Stream #0:0 -> #0:0 (h264 (native) -> hevc (libx265))
  Stream #0:1 -> #0:1 (aac (native) -> vorbis (libvorbis))
Press [q] to stop, [?] for help
x265 [info]: HEVC encoder version 4.1+1-1d117be
x265 [info]: build info [Linux][GCC 14.2.1][64 bit] 8bit+10bit+12bit
x265 [info]: using cpu capabilities: MMX2 SSE2Fast LZCNT SSSE3 SSE4.2 AVX FMA3 BMI2 AVX2
x265 [info]: Main profile, Level-2 (Main tier)
x265 [info]: Thread pool created using 24 threads
x265 [info]: Slices                              : 1
x265 [info]: frame threads / pool features       : 4 / wpp(3 rows)
x265 [warning]: Source height < 720p; disabling lookahead-slices
x265 [info]: Coding QT: max CU size, min CU size : 64 / 8
x265 [info]: Residual QT: max TU size, max depth : 32 / 1 inter / 1 intra
x265 [info]: ME / range / subpel / merge         : hex / 57 / 2 / 3
x265 [info]: Keyframe min / max / scenecut / bias  : 24 / 250 / 40 / 5.00 
x265 [info]: Lookahead / bframes / badapt        : 20 / 4 / 2
x265 [info]: b-pyramid / weightp / weightb       : 1 / 1 / 0
x265 [info]: References / ref-limit  cu / depth  : 3 / off / on
x265 [info]: AQ: mode / str / qg-size / cu-tree  : 2 / 1.0 / 32 / 1
x265 [info]: Rate Control / qCompress            : CRF-28.0 / 0.60
x265 [info]: tools: rd=3 psy-rd=2.00 early-skip rskip mode=1 signhide tmvp
x265 [info]: tools: b-intra strong-intra-smoothing deblock sao dhdr10-info

Output #0, matroska, to 'output.mkv':
  Metadata:
    major_brand     : isom
    minor_version   : 512
    compatible_brands: mp41
    date            : 2008
    title           : Big Buck Bunny
    artist          : Blender Foundation
    composer        : Blender Foundation
    encoder         : Lavf61.7.100
  Stream #0:0(und): Video: hevc, yuv420p(tv, progressive), 320x180 [SAR 1:1 DAR 16:9], q=2-31, 24 fps, 1k tbn (default)
      Metadata:
        creation_time   : 1970-01-01T00:00:00.000000Z
        handler_name    : VideoHandler
        vendor_id       : [0][0][0][0]
        encoder         : Lavc61.19.100 libx265
      Side data:
        cpb: bitrate max/min/avg: 0/0/0 buffer size: 0 vbv_delay: N/A
  Stream #0:1(und): Audio: vorbis (oV[0][0] / 0x566F), 48000 Hz, stereo, fltp (default)
      Metadata:
        creation_time   : 1970-01-01T00:00:00.000000Z
        handler_name    : SoundHandler
        vendor_id       : [0][0][0][0]
        encoder         : Lavc61.19.100 libvorbis
fish: Job 1, 'ffmpeg -i BigBuckBunny_320x180.…' terminated by signal SIGSEGV (Address boundary error)

journalctl -b0 extract:
Feb 19 11:26:20 prime kernel: traps: enc0:0:libx265[735165] general protection fault ip:75cd63ea7a7e sp:75cd4fe50ad0 error:0
Feb 19 11:26:20 prime systemd-coredump[735231]: Process 735148 (ffmpeg) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Feb 19 11:26:20 prime systemd[1]: Started Process Core Dump (PID 735231/UID 0).
Feb 19 11:26:21 prime systemd-coredump[735232]: Process 735148 (ffmpeg) of user 1000 dumped core.
                                                
                                                Module libspa-journal.so without build-id.
                                                Module libspa-support.so without build-id.
                                                Module libcluster-private-samba.so without build-id.
                                                Module libdatrie.so.1 without build-id.
                                                Module libclidns-private-samba.so without build-id.
                                                Module libhx509-private-samba.so without build-id.
                                                Module libwind-private-samba.so without build-id.
                                                Module libcli-ldap-common-private-samba.so without build-id.
                                                Module libflag-mapping-private-samba.so without build-id.
                                                Module libheimbase-private-samba.so without build-id.
                                                Module libhcrypto-private-samba.so without build-id.
                                                Module libroken-private-samba.so without build-id.
                                                Module libasn1-private-samba.so without build-id.
                                                Module libmsghdr-private-samba.so without build-id.
                                                Module libjansson.so.4 without build-id.
                                                Module libMESSAGING-SEND-private-samba.so without build-id.
                                                Module libsamdb.so.0 without build-id.
                                                Module libwbclient.so.0 without build-id.
                                                Module libsamba-modules-private-samba.so without build-id.
                                                Module libasn1util-private-samba.so without build-id.
                                                Module libndr-krb5pac.so.0 without build-id.
                                                Module libFLAC.so.12 without build-id.
                                                Module libcap.so.2 without build-id.
                                                Module libthai.so.0 without build-id.
                                                Module libpangoft2-1.0.so.0 without build-id.
                                                Module libselinux.so.1 without build-id.
                                                Module libmd.so.0 without build-id.
                                                Module libunwind-x86_64.so.8 without build-id.
                                                Module libiov-buf-private-samba.so without build-id.
                                                Module libcli-nbt-private-samba.so without build-id.
                                                Module libaddns-private-samba.so without build-id.
                                                Module libcli-cldap-private-samba.so without build-id.
                                                Module libndr-nbt.so.0 without build-id.
                                                Module libldb.so.2 without build-id.
                                                Module libkrb5-private-samba.so without build-id.
                                                Module libsamdb-common-private-samba.so without build-id.
                                                Module libldbsamba-private-samba.so without build-id.
                                                Module libgssapi-private-samba.so without build-id.
                                                Module libauthkrb5-private-samba.so without build-id.
                                                Module libcom-err-private-samba.so without build-id.
                                                Module libsmb-transport-private-samba.so without build-id.
                                                Module libkrb5samba-private-samba.so without build-id.
                                                Module libtdb.so.1 without build-id.
                                                Module libutil-setid-private-samba.so without build-id.
                                                Module libtime-basic-private-samba.so without build-id.
                                                Module libserver-role-private-samba.so without build-id.
                                                Module libtdb-wrap-private-samba.so without build-id.
                                                Module libmessages-util-private-samba.so without build-id.
                                                Module libmessages-dgm-private-samba.so without build-id.
                                                Module libsys-rw-private-samba.so without build-id.
                                                Module libCHARSET3-private-samba.so without build-id.
                                                Module libinterfaces-private-samba.so without build-id.
                                                Module libutil-reg-private-samba.so without build-id.
                                                Module libtalloc-report-printf-private-samba.so without build-id.
                                                Module libserver-id-db-private-samba.so without build-id.
                                                Module libsamba-cluster-support-private-samba.so without build-id.
                                                Module libsmbd-shim-private-samba.so without build-id.
                                                Module libcommon-auth-private-samba.so without build-id.
                                                Module libsocket-blocking-private-samba.so without build-id.
                                                Module libdbwrap-private-samba.so without build-id.
                                                Module libdcerpc-binding.so.0 without build-id.
                                                Module libgensec-private-samba.so without build-id.
                                                Module libsamba-sockets-private-samba.so without build-id.
                                                Module libutil-tdb-private-samba.so without build-id.
                                                Module libndr-samba-private-samba.so without build-id.
                                                Module libcliauth-private-samba.so without build-id.
                                                Module libnpa-tstream-private-samba.so without build-id.
                                                Module libndr-samba4-private-samba.so without build-id.
                                                Module libstable-sort-private-samba.so without build-id.
                                                Module libjpeg.so.62 without build-id.
                                                Module libsndfile.so.1 without build-id.
                                                Module libxcb-dri3.so.0 without build-id.
                                                Module libX11-xcb.so.1 without build-id.
                                                Module libnuma.so.1 without build-id.
                                                Module libbrotlienc.so.1 without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libjxl_cms.so.0.11 without build-id.
                                                Module libxcb-render.so.0 without build-id.
                                                Module libXrender.so.1 without build-id.
                                                Module libpcre2-8.so.0 without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module libpango-1.0.so.0 without build-id.
                                                Module libpangocairo-1.0.so.0 without build-id.
                                                Module libsharpyuv.so.0 without build-id.
                                                Module libtalloc.so.2 without build-id.
                                                Module libtevent.so.0 without build-id.
                                                Module libbsd.so.0 without build-id.
                                                Module libsecrets3-private-samba.so without build-id.
                                                Module libgenrand-private-samba.so without build-id.
                                                Module libcli-smb-common-private-samba.so without build-id.
                                                Module libsamba-debug-private-samba.so without build-id.
                                                Module libsamba3-util-private-samba.so without build-id.
                                                Module libdcerpc-samba-private-samba.so without build-id.
                                                Module libgse-private-samba.so without build-id.
                                                Module libtevent-util.so.0 without build-id.
                                                Module libndr-standard.so.0 without build-id.
                                                Module libsamba-hostconfig.so.0 without build-id.
                                                Module libsamba-errors.so.1 without build-id.
                                                Module libsamba-credentials.so.1 without build-id.
                                                Module libsamba-util.so.0 without build-id.
                                                Module liblibsmb-private-samba.so without build-id.
                                                Module libndr.so.4 without build-id.
                                                Module libsmbconf.so.0 without build-id.
                                                Module liblibcli-lsa3-private-samba.so without build-id.
                                                Module libmsrpc3-private-samba.so without build-id.
                                                Module libsamba-security-private-samba.so without build-id.
                                                Module libreplace-private-samba.so without build-id.
                                                Module libcjson.so.1 without build-id.
                                                Module libmbedcrypto.so.16 without build-id.
                                                Module libgmp.so.10 without build-id.
                                                Module libhogweed.so.6 without build-id.
                                                Module libnettle.so.8 without build-id.
                                                Module libtasn1.so.6 without build-id.
                                                Module libunistring.so.5 without build-id.
                                                Module libidn2.so.0 without build-id.
                                                Module libp11-kit.so.0 without build-id.
                                                Module libvorbisfile.so.3 without build-id.
                                                Module libogg.so.0 without build-id.
                                                Module libmpg123.so.0 without build-id.
                                                Module libdvdcss.so.2 without build-id.
                                                Module libexpat.so.1 without build-id.
                                                Module libgomp.so.1 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libpng16.so.16 without build-id.
                                                Module libdovi.so.3 without build-id.
                                                Module libunwind.so.8 without build-id.
                                                Module libgraphite2.so.3 without build-id.
                                                Module libflite_cmulex.so.1 without build-id.
                                                Module libflite_usenglish.so.1 without build-id.
                                                Module libpulse-simple.so.0 without build-id.
                                                Module libv4lconvert.so.0 without build-id.
                                                Module libXss.so.1 without build-id.
                                                Module libXrandr.so.2 without build-id.
                                                Module libXfixes.so.3 without build-id.
                                                Module libXi.so.6 without build-id.
                                                Module libXcursor.so.1 without build-id.
                                                Module libpulsecommon-17.0.so without build-id.
                                                Module libGLdispatch.so.0 without build-id.
                                                Module libGLX.so.0 without build-id.
                                                Module libncursesw.so.6 without build-id.
                                                Module libraw1394.so.11 without build-id.
                                                Module libcdio.so.19 without build-id.
                                                Module libXdmcp.so.6 without build-id.
                                                Module libXau.so.6 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Module libstdc++.so.6 without build-id.
                                                Module libatomic.so.1 without build-id.
                                                Module libpipewire-0.3.so.0 without build-id.
                                                Module libvdpau.so.1 without build-id.
                                                Module libva-x11.so.2 without build-id.
                                                Module libva-drm.so.2 without build-id.
                                                Module libsoxr.so.0 without build-id.
                                                Module libkvazaar.so.7 without build-id.
                                                Module libopenh264.so.7 without build-id.
                                                Module libxvidcore.so.4 without build-id.
                                                Module libxavs.so.1 without build-id.
                                                Module libxeve.so.0 without build-id.
                                                Module libx265.so.215 without build-id.
                                                Module libx264.so.164 without build-id.
                                                Module libwebp.so.7 without build-id.
                                                Module libvvenc.so.1.13 without build-id.
                                                Module libvorbisenc.so.2 without build-id.
                                                Module libvorbis.so.0 without build-id.
                                                Module libvo-amrwbenc.so.0 without build-id.
                                                Module libtwolame.so.0 without build-id.
                                                Module libtheoradec.so.1 without build-id.
                                                Module libtheoraenc.so.1 without build-id.
                                                Module libSvtAv1Enc.so.2 without build-id.
                                                Module libspeex.so.1 without build-id.
                                                Module libshine.so.3 without build-id.
                                                Module librav1e.so.0.7 without build-id.
                                                Module libopus.so.0 without build-id.
                                                Module libopenjp2.so.7 without build-id.
                                                Module libopencore-amrnb.so.0 without build-id.
                                                Module libmp3lame.so.0 without build-id.
                                                Module liblc3.so.1 without build-id.
                                                Module libjxl_threads.so.0.11 without build-id.
                                                Module libjxl.so.0.11 without build-id.
                                                Module libilbc.so.3 without build-id.
                                                Module libgsm.so without build-id.
                                                Module libcodec2.so.1.2 without build-id.
                                                Module libaom.so.3 without build-id.
                                                Module libsnappy.so.1 without build-id.
                                                Module libzvbi.so.0 without build-id.
                                                Module libxevd.so.0 without build-id.
                                                Module librsvg-2.so.2 without build-id.
                                                Module libopencore-amrwb.so.0 without build-id.
                                                Module libdav1d.so.7 without build-id.
                                                Module libcelt0.so.2 without build-id.
                                                Module libaribb24.so.0 without build-id.
                                                Module libaribcaption.so without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module libwebpmux.so.3 without build-id.
                                                Module libvpx.so.9 without build-id.
                                                Module libvulkan.so without build-id.
                                                Module libsmbclient.so.0 without build-id.
                                                Module libssh.so.4 without build-id.
                                                Module libsrt.so.1.5 without build-id.
                                                Module librist.so.4 without build-id.
                                                Module libgnutls.so.30 without build-id.
                                                Module libbluray.so.2 without build-id.
                                                Module libchromaprint.so.1 without build-id.
                                                Module libopenmpt.so.0 without build-id.
                                                Module libmodplug.so.1 without build-id.
                                                Module libgme.so.0 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libxml2.so.2 without build-id.
                                                Module libdvdread.so.8 without build-id.
                                                Module libdvdnav.so.4 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module libmfx.so.1 without build-id.
                                                Module libfreetype.so.6 without build-id.
                                                Module libfontconfig.so.1 without build-id.
                                                Module libqrencode.so.4 without build-id.
                                                Module libOpenCL.so.1 without build-id.
                                                Module libshaderc_shared.so.1 without build-id.
                                                Module libzimg.so.2 without build-id.
                                                Module libzmq.so.5 without build-id.
                                                Module libvidstab.so.1.2 without build-id.
                                                Module libva.so.2 without build-id.
                                                Module libass.so.9 without build-id.
                                                Module libquirc.so without build-id.
                                                Module libvmaf.so.3 without build-id.
                                                Module libplacebo.so.349 without build-id.
                                                Module liblcms2.so.2 without build-id.
                                                Module libfribidi.so.0 without build-id.
                                                Module libharfbuzz.so.0 without build-id.
                                                Module libflite.so.1 without build-id.
                                                Module libflite_cmu_us_slt.so.1 without build-id.
                                                Module libflite_cmu_us_rms.so.1 without build-id.
                                                Module libflite_cmu_us_kal16.so.1 without build-id.
                                                Module libflite_cmu_us_kal.so.1 without build-id.
                                                Module libflite_cmu_us_awb.so.1 without build-id.
                                                Module libmysofa.so.1 without build-id.
                                                Module librubberband.so.3 without build-id.
                                                Module libbs2b.so.0 without build-id.
                                                Module libXext.so.6 without build-id.
                                                Module libX11.so.6 without build-id.
                                                Module libXv.so.1 without build-id.
                                                Module libv4l2.so.0 without build-id.
                                                Module libSDL2-2.0.so.0 without build-id.
                                                Module libpulse.so.0 without build-id.
                                                Module libGL.so.1 without build-id.
                                                Module libcaca.so.0 without build-id.
                                                Module libasound.so.2 without build-id.
                                                Module libdc1394.so.26 without build-id.
                                                Module libcdio_cdda.so.2 without build-id.
                                                Module libcdio_paranoia.so.2 without build-id.
                                                Module libxcb-xfixes.so.0 without build-id.
                                                Module libxcb-shape.so.0 without build-id.
                                                Module libxcb-shm.so.0 without build-id.
                                                Module libxcb.so.1 without build-id.
                                                Module libopenal.so.1 without build-id.
                                                Module libdrm.so.2 without build-id.
                                                Module libjack.so.0 without build-id.
                                                Module libavutil.so.59 without build-id.
                                                Module libswscale.so.8 without build-id.
                                                Module libswresample.so.5 without build-id.
                                                Module libpostproc.so.58 without build-id.
                                                Module libavcodec.so.61 without build-id.
                                                Module libavformat.so.61 without build-id.
                                                Module libavfilter.so.10 without build-id.
                                                Module libavdevice.so.61 without build-id.
                                                Stack trace of thread 735165:
                                                #0  0x000075cd63ea7a7e free (libc.so.6 + 0xa7a7e)
                                                #1  0x000075cd659c3293 libx265_encode_frame (libavcodec.so.61 + 0x5c3293)
                                                #2  0x000075cd6573b0f6 ff_encode_encode_cb (libavcodec.so.61 + 0x33b0f6)
                                                #3  0x000075cd6573b46e encode_receive_packet_internal (libavcodec.so.61 + 0x33b46e)
                                                #4  0x000075cd6573b73f avcodec_send_frame (libavcodec.so.61 + 0x33b73f)
                                                #5  0x000000000041677a n/a (n/a + 0x0)
                                                ELF object binary architecture: AMD x86-64
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250217.d903f53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mcc60xd1xgpcrmmniqmd70hk3b3ck6bx-source`

### Notify maintainers

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383210
