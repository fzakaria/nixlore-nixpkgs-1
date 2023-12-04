From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Mon, 04 Dec 2023 16:27:50 +0000
Message-ID: <271313.c1839003378@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1839003378
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I was able to replicated the issue using `yt-dlp` feature of cutting videos using the patch:
```console
$ yt-dlp https://youtu.be/kX7ldIKFD60 --progress --console-title --embed-metadata -S "vcodec:h264,ext:mp4:m4a" --download-sections "*0-15" --force-keyframes-at-cuts --no-config-location --verbose

[debug] Command-line config: ['https://youtu.be/kX7ldIKFD60', '--progress', '--console-title', '--embed-metadata', '-S', 'vcodec:h264,ext:mp4:m4a', '--download-sections', '*0-15', '--force-keyframes-at-cuts', '--no-config-location', '--verbose']
[debug] Encodings: locale UTF-8, fs utf-8, pref UTF-8, out utf-8, error utf-8, screen utf-8
[debug] yt-dlp version stable@2023.11.16 from yt-dlp/yt-dlp [24f827875] (pip)
[debug] Python 3.11.6 (CPython arm64 64bit) - macOS-14.1.2-arm64-arm-64bit (OpenSSL 3.0.12 24 Oct 2023)
[debug] exe versions: ffmpeg 6.0 (setts), ffprobe 6.0, rtmpdump 2.4
[debug] Optional libraries: Cryptodome-3.18.0, brotli-1.1.0, certifi-2023.07.22, mutagen-1.47.0, secretstorage-3.3.3, sqlite3-3.43.2, websockets-11.0.3
[debug] Proxy map: {}
[debug] Request Handlers: urllib
[debug] Loaded 1901 extractors
[youtube] Extracting URL: https://youtu.be/kX7ldIKFD60
[youtube] kX7ldIKFD60: Downloading webpage
[youtube] kX7ldIKFD60: Downloading ios player API JSON
[youtube] kX7ldIKFD60: Downloading android player API JSON
[youtube] kX7ldIKFD60: Downloading m3u8 information
[debug] Sort order given by user: vcodec:h264, ext:mp4:m4a
[debug] Sort order given by extractor: quality, res, fps, hdr:12, source, vcodec:vp9.2, channels, acodec, lang, proto
[debug] Formats sorted by: hasvid, ie_pref, vcodec:h264(7), vext:mp4(6), aext:m4a(8), quality, res, fps, hdr:12(7), source, channels, acodec, lang, proto, size, br, asr, hasaud, id
[debug] Default format spec: bestvideo*+bestaudio/best
[info] kX7ldIKFD60: Downloading 1 format(s): 137+140
[info] kX7ldIKFD60: Downloading 1 time ranges: 0.0-15.0
[debug] Invoking ffmpeg downloader on "https://rr3---sn-nv47zn7y.googlevideo.com/videoplayback?expire=1701729471&ei=XwBuZcHBKeWbi9oPyN-9wAg&ip=89.106.102.99&id=o-ADLj0_P60qzqN_-ZVHep1lfct-U4C-Y9K8F1Hv28UsgD&itag=137&source=youtube&requiressl=yes&xpc=EgVo2aDSNQ%3D%3D&mh=0C&mm=31%2C29&mn=sn-nv47zn7y%2Csn-nv47lnsk&ms=au%2Crdu&mv=m&mvi=3&pl=23&initcwndbps=1516250&vprv=1&svpuc=1&mime=video%2Fmp4&gir=yes&clen=36613731&dur=244.827&lmt=1699035745684907&mt=1701707365&fvip=2&keepalive=yes&fexp=24007246&c=IOS&txp=4535434&sparams=expire%2Cei%2Cip%2Cid%2Citag%2Csource%2Crequiressl%2Cxpc%2Cvprv%2Csvpuc%2Cmime%2Cgir%2Cclen%2Cdur%2Clmt&sig=ANLwegAwRAIgMiqa5jBsmPZ7T21gr08ylP9qYkuOdepaCtBoMxIzOqwCIGRkZwvA3BAn8XygXX8LXTW5iCz4lmjFjHVm_b2YxjJ3&lsparams=mh%2Cmm%2Cmn%2Cms%2Cmv%2Cmvi%2Cpl%2Cinitcwndbps&lsig=AM8Gb2swRQIhAPX6j7NEOrOwWL8amRN9y4Fg1dtyfsXT2V_dOQGAZqJKAiBz9HdLw-uSyFPpvF5ae4xp42XKSfj_N4H_Txhh14exmQ%3D%3D", "https://rr3---sn-nv47zn7y.googlevideo.com/videoplayback?expire=1701729471&ei=XwBuZcHBKeWbi9oPyN-9wAg&ip=89.106.102.99&id=o-ADLj0_P60qzqN_-ZVHep1lfct-U4C-Y9K8F1Hv28UsgD&itag=140&source=youtube&requiressl=yes&xpc=EgVo2aDSNQ%3D%3D&mh=0C&mm=31%2C29&mn=sn-nv47zn7y%2Csn-nv47lnsk&ms=au%2Crdu&mv=m&mvi=3&pl=23&initcwndbps=1516250&vprv=1&svpuc=1&mime=audio%2Fmp4&gir=yes&clen=3963790&dur=244.877&lmt=1699034776001956&mt=1701707365&fvip=2&keepalive=yes&fexp=24007246&c=IOS&txp=4532434&sparams=expire%2Cei%2Cip%2Cid%2Citag%2Csource%2Crequiressl%2Cxpc%2Cvprv%2Csvpuc%2Cmime%2Cgir%2Cclen%2Cdur%2Clmt&sig=ANLwegAwRAIgB6r68De3A7mii7M1jZ9IbAVTKVX4BLKzhAv_zggCLVkCIE7MlbsalcgehmqSN9lGhXKB5leG-l0rRSWzPvHOuFwc&lsparams=mh%2Cmm%2Cmn%2Cms%2Cmv%2Cmvi%2Cpl%2Cinitcwndbps&lsig=AM8Gb2swRQIhAPX6j7NEOrOwWL8amRN9y4Fg1dtyfsXT2V_dOQGAZqJKAiBz9HdLw-uSyFPpvF5ae4xp42XKSfj_N4H_Txhh14exmQ%3D%3D"
[download] Destination: Midnight Grand Orchestra『夜を待つよ』Music Video [kX7ldIKFD60].mp4
[debug] ffmpeg command line: ffmpeg -y -loglevel verbose -headers 'User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4556.0 Safari/537.36
Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8
Accept-Language: en-us,en;q=0.5
Sec-Fetch-Mode: navigate
' -t 15.0 -i 'https://rr3---sn-nv47zn7y.googlevideo.com/videoplayback?expire=1701729471&ei=XwBuZcHBKeWbi9oPyN-9wAg&ip=89.106.102.99&id=o-ADLj0_P60qzqN_-ZVHep1lfct-U4C-Y9K8F1Hv28UsgD&itag=137&source=youtube&requiressl=yes&xpc=EgVo2aDSNQ%3D%3D&mh=0C&mm=31%2C29&mn=sn-nv47zn7y%2Csn-nv47lnsk&ms=au%2Crdu&mv=m&mvi=3&pl=23&initcwndbps=1516250&vprv=1&svpuc=1&mime=video%2Fmp4&gir=yes&clen=36613731&dur=244.827&lmt=1699035745684907&mt=1701707365&fvip=2&keepalive=yes&fexp=24007246&c=IOS&txp=4535434&sparams=expire%2Cei%2Cip%2Cid%2Citag%2Csource%2Crequiressl%2Cxpc%2Cvprv%2Csvpuc%2Cmime%2Cgir%2Cclen%2Cdur%2Clmt&sig=ANLwegAwRAIgMiqa5jBsmPZ7T21gr08ylP9qYkuOdepaCtBoMxIzOqwCIGRkZwvA3BAn8XygXX8LXTW5iCz4lmjFjHVm_b2YxjJ3&lsparams=mh%2Cmm%2Cmn%2Cms%2Cmv%2Cmvi%2Cpl%2Cinitcwndbps&lsig=AM8Gb2swRQIhAPX6j7NEOrOwWL8amRN9y4Fg1dtyfsXT2V_dOQGAZqJKAiBz9HdLw-uSyFPpvF5ae4xp42XKSfj_N4H_Txhh14exmQ%3D%3D' -headers 'User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4556.0 Safari/537.36
Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8
Accept-Language: en-us,en;q=0.5
Sec-Fetch-Mode: navigate
' -t 15.0 -i 'https://rr3---sn-nv47zn7y.googlevideo.com/videoplayback?expire=1701729471&ei=XwBuZcHBKeWbi9oPyN-9wAg&ip=89.106.102.99&id=o-ADLj0_P60qzqN_-ZVHep1lfct-U4C-Y9K8F1Hv28UsgD&itag=140&source=youtube&requiressl=yes&xpc=EgVo2aDSNQ%3D%3D&mh=0C&mm=31%2C29&mn=sn-nv47zn7y%2Csn-nv47lnsk&ms=au%2Crdu&mv=m&mvi=3&pl=23&initcwndbps=1516250&vprv=1&svpuc=1&mime=audio%2Fmp4&gir=yes&clen=3963790&dur=244.877&lmt=1699034776001956&mt=1701707365&fvip=2&keepalive=yes&fexp=24007246&c=IOS&txp=4532434&sparams=expire%2Cei%2Cip%2Cid%2Citag%2Csource%2Crequiressl%2Cxpc%2Cvprv%2Csvpuc%2Cmime%2Cgir%2Cclen%2Cdur%2Clmt&sig=ANLwegAwRAIgB6r68De3A7mii7M1jZ9IbAVTKVX4BLKzhAv_zggCLVkCIE7MlbsalcgehmqSN9lGhXKB5leG-l0rRSWzPvHOuFwc&lsparams=mh%2Cmm%2Cmn%2Cms%2Cmv%2Cmvi%2Cpl%2Cinitcwndbps&lsig=AM8Gb2swRQIhAPX6j7NEOrOwWL8amRN9y4Fg1dtyfsXT2V_dOQGAZqJKAiBz9HdLw-uSyFPpvF5ae4xp42XKSfj_N4H_Txhh14exmQ%3D%3D' -map 0:0 -map 1:0 -f mp4 'file:Midnight Grand Orchestra『夜を待つよ』Music Video [kX7ldIKFD60].mp4.part'
ffmpeg version 6.0 Copyright (c) 2000-2023 the FFmpeg developers
  built with clang version 16.0.6
  configuration: --disable-static --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-headless-6.0 --target_os=darwin --arch=aarch64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --enable-shared --enable-pic --disable-small --enable-runtime-cpudetect --disable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/82r6g80fmdsfrxy0ss5sjlbihnj84nni-ffmpeg-headless-6.0-data/share/ffmpeg --enable-ffmpeg --disable-ffplay --enable-ffprobe --bindir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-headless-6.0-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-postproc --enable-swresample --enable-swscale --libdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-headless-6.0-lib/lib --incdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-headless-6.0-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-headless-6.0-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-headless-6.0-doc/share/doc/ffmpeg --disable-alsa --enable-bzlib --disable-libcelt --disable-cuda --disable-cuda-llvm --enable-libdav1d --disable-libfdk-aac --disable-libflite --enable-fontconfig --enable-libfreetype --disable-frei0r --disable-libfribidi --disable-libgme --enable-gnutls --disable-libgsm --disable-ladspa --enable-libmp3lame --disable-libaom --enable-libass --disable-libbluray --disable-libbs2b --disable-libdc1394 --disable-libdrm --enable-iconv --disable-libjack --disable-libmfx --disable-libmodplug --disable-libmysofa --enable-libopus --disable-librsvg --enable-libsrt --enable-libssh --disable-libtensorflow --enable-libtheora --disable-libv4l2 --disable-v4l2-m2m --disable-vaapi --disable-vdpau --enable-libvorbis --disable-libvmaf --enable-libvpx --disable-libwebp --disable-xlib --disable-libxcb --disable-libxcb-shm --disable-libxcb-xfixes --disable-libxcb-shape --disable-libxml2 --enable-lzma --disable-cuvid --disable-nvdec --disable-nvenc --disable-openal --disable-opencl --disable-libopencore-amrnb --disable-opengl --disable-libopenh264 --disable-libopenjpeg --disable-libopenmpt --disable-libpulse --disable-librav1e --disable-libsvtav1 --disable-librtmp --disable-sdl2 --enable-libsoxr --enable-libspeex --disable-libvidstab --disable-libvo-amrwbenc --enable-libx264 --enable-libx265 --disable-libxavs --enable-libxvid --disable-libzmq --enable-libzimg --enable-zlib --disable-vulkan --disable-libglslang --disable-libsmbclient --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping --cc=clang --cxx=clang++
  libavutil      58.  2.100 / 58.  2.100
  libavcodec     60.  3.100 / 60.  3.100
  libavformat    60.  3.100 / 60.  3.100
  libavdevice    60.  1.100 / 60.  1.100
  libavfilter     9.  3.100 /  9.  3.100
  libswscale      7.  1.100 /  7.  1.100
  libswresample   4. 10.100 /  4. 10.100
  libpostproc    57.  1.100 / 57.  1.100
[tcp @ 0x600000554090] Starting connection attempt to 173.194.15.72 port 443
[tcp @ 0x600000554090] Successfully connected to 173.194.15.72 port 443
[mov,mp4,m4a,3gp,3g2,mj2 @ 0x125e06090] advanced_editlist does not work with fragmented MP4. disabling.
[h264 @ 0x125e2a180] Reinit context to 1920x1088, pix_fmt: yuv420p
Input #0, mov,mp4,m4a,3gp,3g2,mj2, from 'https://rr3---sn-nv47zn7y.googlevideo.com/videoplayback?expire=1701729471&ei=XwBuZcHBKeWbi9oPyN-9wAg&ip=89.106.102.99&id=o-ADLj0_P60qzqN_-ZVHep1lfct-U4C-Y9K8F1Hv28UsgD&itag=137&source=youtube&requiressl=yes&xpc=EgVo2aDSNQ%3D%3D&mh=0C&mm=31%2C29&mn=sn-nv47zn7y%2Csn-nv47lnsk&ms=au%2Crdu&mv=m&mvi=3&pl=23&initcwndbps=1516250&vprv=1&svpuc=1&mime=video%2Fmp4&gir=yes&clen=36613731&dur=244.827&lmt=1699035745684907&mt=1701707365&fvip=2&keepalive=yes&fexp=24007246&c=IOS&txp=4535434&sparams=expire%2Cei%2Cip%2Cid%2Citag%2Csource%2Crequiressl%2Cxpc%2Cvprv%2Csvpuc%2Cmime%2Cgir%2Cclen%2Cdur%2Clmt&sig=ANLwegAwRAIgMiqa5jBsmPZ7T21gr08ylP9qYkuOdepaCtBoMxIzOqwCIGRkZwvA3BAn8XygXX8LXTW5iCz4lmjFjHVm_b2YxjJ3&lsparams=mh%2Cmm%2Cmn%2Cms%2Cmv%2Cmvi%2Cpl%2Cinitcwndbps&lsig=AM8Gb2swRQIhAPX6j7NEOrOwWL8amRN9y4Fg1dtyfsXT2V_dOQGAZqJKAiBz9HdLw-uSyFPpvF5ae4xp42XKSfj_N4H_Txhh14exmQ%3D%3D':
  Metadata:
    major_brand     : dash
    minor_version   : 0
    compatible_brands: iso6avc1mp41
    creation_time   : 2023-11-03T18:18:19.000000Z
  Duration: 00:04:04.83, start: 0.000000, bitrate: 1196 kb/s
  Stream #0:0[0x1](und): Video: h264 (High), 1 reference frame (avc1 / 0x31637661), yuv420p(tv, bt709, progressive, left), 1920x1080 (1920x1088) [SAR 1:1 DAR 16:9], 10 kb/s, 23.98 fps, 23.98 tbr, 24k tbn (default)
    Metadata:
      creation_time   : 2023-11-03T18:18:19.000000Z
      handler_name    : ISO Media file produced by Google Inc.
      vendor_id       : [0][0][0][0]
[tcp @ 0x600000540090] Starting connection attempt to 173.194.15.72 port 443
[tcp @ 0x600000540090] Successfully connected to 173.194.15.72 port 443
[mov,mp4,m4a,3gp,3g2,mj2 @ 0x107a04d40] advanced_editlist does not work with fragmented MP4. disabling.
Input #1, mov,mp4,m4a,3gp,3g2,mj2, from 'https://rr3---sn-nv47zn7y.googlevideo.com/videoplayback?expire=1701729471&ei=XwBuZcHBKeWbi9oPyN-9wAg&ip=89.106.102.99&id=o-ADLj0_P60qzqN_-ZVHep1lfct-U4C-Y9K8F1Hv28UsgD&itag=140&source=youtube&requiressl=yes&xpc=EgVo2aDSNQ%3D%3D&mh=0C&mm=31%2C29&mn=sn-nv47zn7y%2Csn-nv47lnsk&ms=au%2Crdu&mv=m&mvi=3&pl=23&initcwndbps=1516250&vprv=1&svpuc=1&mime=audio%2Fmp4&gir=yes&clen=3963790&dur=244.877&lmt=1699034776001956&mt=1701707365&fvip=2&keepalive=yes&fexp=24007246&c=IOS&txp=4532434&sparams=expire%2Cei%2Cip%2Cid%2Citag%2Csource%2Crequiressl%2Cxpc%2Cvprv%2Csvpuc%2Cmime%2Cgir%2Cclen%2Cdur%2Clmt&sig=ANLwegAwRAIgB6r68De3A7mii7M1jZ9IbAVTKVX4BLKzhAv_zggCLVkCIE7MlbsalcgehmqSN9lGhXKB5leG-l0rRSWzPvHOuFwc&lsparams=mh%2Cmm%2Cmn%2Cms%2Cmv%2Cmvi%2Cpl%2Cinitcwndbps&lsig=AM8Gb2swRQIhAPX6j7NEOrOwWL8amRN9y4Fg1dtyfsXT2V_dOQGAZqJKAiBz9HdLw-uSyFPpvF5ae4xp42XKSfj_N4H_Txhh14exmQ%3D%3D':
  Metadata:
    major_brand     : dash
    minor_version   : 0
    compatible_brands: iso6mp41
    creation_time   : 2023-11-03T17:48:52.000000Z
  Duration: 00:04:04.88, start: 0.000000, bitrate: 129 kb/s
  Stream #1:0[0x1](eng): Audio: aac (LC) (mp4a / 0x6134706D), 44100 Hz, stereo, fltp, 5 kb/s (default)
    Metadata:
      creation_time   : 2023-11-03T17:48:52.000000Z
      handler_name    : ISO Media file produced by Google Inc.
      vendor_id       : [0][0][0][0]
Stream mapping:
  Stream #0:0 -> #0:0 (h264 (native) -> h264 (libx264))
  Stream #1:0 -> #0:1 (aac (native) -> aac (native))
Press [q] to stop, [?] for help
[h264 @ 0x125e512f0] Reinit context to 1920x1088, pix_fmt: yuv420p
[graph 0 input from stream 0:0 @ 0x6000000513f0] w:1920 h:1080 pixfmt:yuv420p tb:1/24000 fr:24000/1001 sar:1/1
[libx264 @ 0x125e4f7d0] using SAR=1/1
[libx264 @ 0x125e4f7d0] using cpu capabilities: ARMv8 NEON
[libx264 @ 0x125e4f7d0] profile High, level 4.0, 4:2:0, 8-bit
[libx264 @ 0x125e4f7d0] 264 - core 163 - H.264/MPEG-4 AVC codec - Copyleft 2003-2021 - http://www.videolan.org/x264.html - options: cabac=1 ref=3 deblock=1:0:0 analyse=0x3:0x113 me=hex subme=7 psy=1 psy_rd=1.00:0.00 mixed_ref=1 me_range=16 chroma_me=1 trellis=1 8x8dct=1 cqm=0 deadzone=21,11 fast_pskip=1 chroma_qp_offset=-2 threads=12 lookahead_threads=2 sliced_threads=0 nr=0 decimate=1 interlaced=0 bluray_compat=0 constrained_intra=0 bframes=3 b_pyramid=2 b_adapt=1 b_bias=0 direct=1 weightb=1 open_gop=0 weightp=2 keyint=250 keyint_min=23 scenecut=40 intra_refresh=0 rc_lookahead=40 rc=crf mbtree=1 crf=23.0 qcomp=0.60 qpmin=0 qpmax=69 qpstep=4 ip_ratio=1.40 aq=1:1.00
[graph_1_in_1_0 @ 0x600000051600] tb:1/44100 samplefmt:fltp samplerate:44100 chlayout:stereo
Output #0, mp4, to 'file:Midnight Grand Orchestra『夜を待つよ』Music Video [kX7ldIKFD60].mp4.part':
  Metadata:
    major_brand     : dash
    minor_version   : 0
    compatible_brands: iso6avc1mp41
    encoder         : Lavf60.3.100
  Stream #0:0(und): Video: h264, 1 reference frame (avc1 / 0x31637661), yuv420p(tv, bt709, progressive, left), 1920x1080 (0x0) [SAR 1:1 DAR 16:9], q=2-31, 23.98 fps, 24k tbn (default)
    Metadata:
      creation_time   : 2023-11-03T18:18:19.000000Z
      handler_name    : ISO Media file produced by Google Inc.
      vendor_id       : [0][0][0][0]
      encoder         : Lavc60.3.100 libx264
    Side data:
      cpb: bitrate max/min/avg: 0/0/0 buffer size: 0 vbv_delay: N/A
  Stream #0:1(eng): Audio: aac (LC) (mp4a / 0x6134706D), 44100 Hz, stereo, fltp, delay 1024, 128 kb/s (default)
    Metadata:
      creation_time   : 2023-11-03T17:48:52.000000Z
      handler_name    : ISO Media file produced by Google Inc.
      vendor_id       : [0][0][0][0]
      encoder         : Lavc60.3.100 aac
frame=    0 fps=0.0 q=0.0 size=       0kB time=-577014:32:22.77 bitrate=  -0.0kbits/s speed=N/A

ERROR: ffmpeg exited with code -11
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/bin/.yt-dlp-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/__init__.py", line 1008, in main
    _exit(*variadic(_real_main(argv)))
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/__init__.py", line 998, in _real_main
    return ydl.download(all_urls)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 3511, in download
    self.__download_wrapper(self.extract_info)(
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 3486, in wrapper
    res = func(*args, **kwargs)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 1556, in extract_info
    return self.__extract_info(url, self.get_info_extractor(key), download, extra_info, process)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 1567, in wrapper
    return func(self, *args, **kwargs)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 1723, in __extract_info
    return self.process_ie_result(ie_result, download, extra_info)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 1782, in process_ie_result
    ie_result = self.process_video_result(ie_result, download=download)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 2922, in process_video_result
    self.process_info(new_info)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 3335, in process_info
    success, real_download = self.dl(temp_filename, info_dict)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 3109, in dl
    return fd.download(name, new_info, subtitle)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/downloader/common.py", line 455, in download
    ret = self.real_download(filename, info_dict)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/downloader/external.py", line 80, in real_download
    self.report_error('%s exited with code %d' % (
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 1045, in report_error
    self.trouble(f'{self._format_err("ERROR:", self.Styles.ERROR)} {message}', *args, **kwargs)
  File "/nix/store/6x12ka70fnnfanzarrggkjg2zsh388wz-python3.11-yt-dlp-2023.11.16/lib/python3.11/site-packages/yt_dlp/YoutubeDL.py", line 973, in trouble
    tb_data = traceback.format_list(traceback.extract_stack())
```
