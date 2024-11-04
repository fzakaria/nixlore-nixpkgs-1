From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add librist
Date: Mon, 04 Nov 2024 00:36:31 +0000
Message-ID: <353473.c2453651488@nixpkgs.nixlore.dev>
In-Reply-To: <353473@nixpkgs.nixlore.dev>
References: <353473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353473#issuecomment-2453651488
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

G'day.

Thanks for the continued feedback.

Sorry, I thought you might have been interested to understand more about RIST, and hope the links help others searching the Internets.

RIST is mostly for improved resilience for multicast transport, and is in a lot of way an alternative to SRT.  SRT is unicast only.

RIST support was added to ffmpeg ~4 years ago.  I don't know entirely how much testing was performed, but certainly enough for the ffmpeg core team.  The commit is here:
https://code.videolan.org/rist/ffmpeg/-/commit/d2765591220d2bc6230617246c64ac482410fb57

ffmpeg rist protocol documentation is here
https://ffmpeg.org/ffmpeg-protocols.html#rist

RIST is definitely a headless candidate, in that essentially to use this, you would receive or generate a stream, and add the RIST buffer on a "server" side.  Then the RTP packets will traverse the network, and the downstream clients can send NACKs.

Example command to send a udp MPEGTS stream with RIST buffer of 10seconds:
```
/nix/store/9mb44n85dv2c9glsqmshwbg1lnrmw9r4-ffmpeg-7.1-bin/bin/ffmpeg -loglevel info -re -f lavfi -i "smptehdbars=rate=30:size=1920x1080" -f lavfi -i sine=frequency=1000:sample_rate=48000 -vf "drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf:timecode=\'01\:00\:00\;00\':r=30:x=(sin(t)+1)/2*(W-tw):y=(cos(t/0.625)+1)/2*(H-th):fontsize=(h/10):fontcolor=blue:box=1:boxcolor=0x00000099:textfile=textfile" -c:v libx264 -r 30 -profile:v high -g 30 -pix_fmt yuv420p -preset ultrafast -tune zerolatency -crf 30 -c:a aac -ac 2 -map 0 -map 1 -f mpegts -fec prompeg=l=8:d=8 rist://232.0.0.1:6666?pkt_size=1490\&buffer_size=10s
```
Example output
```
[das@t:~]$ /nix/store/9mb44n85dv2c9glsqmshwbg1lnrmw9r4-ffmpeg-7.1-bin/bin/ffmpeg -loglevel info -re -f lavfi -i "smptehdbars=rate=30:size=1920x1080" -f lavfi -i sine=frequency=1000:sample_rate=48000 -vf "drawtext=fontfile=/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf:timecode=\'01\:00\:00\;00\':r=30:x=(sin(t)+1)/2*(W-tw):y=(cos(t/0.625)+1)/2*(H-th):fontsize=(h/10):fontcolor=blue:box=1:boxcolor=0x00000099:textfile=textfile" -c:v libx264 -r 30 -profile:v high -g 30 -pix_fmt yuv420p -preset ultrafast -tune zerolatency -crf 30 -c:a aac -ac 2 -map 0 -map 1 -f mpegts -fec prompeg=l=8:d=8 rist://232.0.0.1:6666?pkt_size=1490\&buffer_size=10s 
ffmpeg version 7.1 Copyright (c) 2000-2024 the FFmpeg developers
  built with gcc 13.3.0 (GCC)
  configuration: --disable-static --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-7.1 --target_os=linux --arch=x86_64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --disable-static --enable-shared --enable-pic --disable-thumb --disable-small --enable-runtime-cpudetect --disable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/7kxrn9y0qwbyz92ji9x6z9k6rr932cf2-ffmpeg-7.1-data/share/ffmpeg --enable-ffmpeg --enable-ffplay --enable-ffprobe --bindir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-7.1-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-postproc --enable-swresample --enable-swscale --libdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-7.1-lib/lib --incdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-7.1-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-7.1-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-7.1-doc/share/doc/ffmpeg --enable-alsa --enable-amf --enable-libaom --disable-appkit --disable-libaribb24 --disable-libaribcaption --enable-libass --disable-audiotoolbox --disable-avfoundation --disable-avisynth --disable-libbluray --disable-libbs2b --enable-bzlib --disable-libcaca --disable-libcdio --enable-libcelt --disable-chromaprint --disable-libcodec2 --disable-coreimage --disable-cuda --disable-cuda-llvm --disable-cuda-nvcc --enable-cuvid --enable-libdav1d --disable-libdc1394 --enable-libdrm --disable-libdvdnav --disable-libdvdread --disable-libfdk-aac --enable-ffnvcodec --disable-libflite --enable-fontconfig --enable-libfontconfig --enable-libfreetype --disable-frei0r --disable-libfribidi --disable-libgme --enable-gnutls --disable-libgsm --enable-libharfbuzz --enable-iconv --disable-libilbc --disable-libjack --disable-libjxl --disable-ladspa --disable-lcms2 --enable-lzma --disable-metal --disable-libmfx --disable-libmodplug --enable-libmp3lame --disable-libmysofa --disable-libnpp --enable-nvdec --enable-nvenc --disable-openal --disable-opencl --disable-libopencore-amrnb --disable-libopencore-amrwb --disable-opengl --disable-libopenh264 --enable-libopenjpeg --disable-libopenmpt --enable-libopus --disable-libplacebo --enable-libpulse --disable-libqrencode --disable-libquirc --disable-librav1e --enable-librist --disable-librtmp --disable-librubberband --disable-libsmbclient --enable-sdl2 --disable-libshaderc --disable-libshine --disable-libsnappy --enable-libsoxr --enable-libspeex --enable-libsrt --enable-libssh --disable-librsvg --enable-libsvtav1 --disable-libtensorflow --enable-libtheora --disable-libtwolame --enable-libv4l2 --enable-v4l2-m2m --enable-vaapi --enable-vdpau --disable-libvpl --disable-videotoolbox --enable-libvidstab --disable-libvmaf --disable-libvo-amrwbenc --enable-libvorbis --enable-libvpx --enable-vulkan --enable-libwebp --enable-libx264 --enable-libx265 --disable-libxavs --disable-libxcb --disable-libxcb-shape --disable-libxcb-shm --disable-libxcb-xfixes --disable-libxevd --disable-libxeve --disable-xlib --disable-libxml2 --enable-libxvid --enable-libzimg --enable-zlib --disable-libzmq --disable-libzvbi --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
  libavutil      59. 39.100 / 59. 39.100
  libavcodec     61. 19.100 / 61. 19.100
  libavformat    61.  7.100 / 61.  7.100
  libavdevice    61.  3.100 / 61.  3.100
  libavfilter    10.  4.100 / 10.  4.100
  libswscale      8.  3.100 /  8.  3.100
  libswresample   5.  3.100 /  5.  3.100
  libpostproc    58.  3.100 / 58.  3.100
Input #0, lavfi, from 'smptehdbars=rate=30:size=1920x1080':
  Duration: N/A, start: 0.000000, bitrate: N/A
  Stream #0:0: Video: wrapped_avframe, yuv420p, 1920x1080 [SAR 1:1 DAR 16:9], 30 fps, 30 tbr, 30 tbn
Input #1, lavfi, from 'sine=frequency=1000:sample_rate=48000':
  Duration: N/A, start: 0.000000, bitrate: 768 kb/s
  Stream #1:0: Audio: pcm_s16le, 48000 Hz, mono, s16, 768 kb/s
Unknown or invalid parameter pkt_size
Unknown or invalid parameter buffer_size
Stream mapping:
  Stream #0:0 -> #0:0 (wrapped_avframe (native) -> h264 (libx264))
  Stream #1:0 -> #0:1 (pcm_s16le (native) -> aac (native))
Press [q] to stop, [?] for help
[libx264 @ 0x3f439500] using SAR=1/1
[libx264 @ 0x3f439500] using cpu capabilities: MMX2 SSE2Fast SSSE3 SSE4.2 AVX FMA3 BMI2 AVX2
[libx264 @ 0x3f439500] profile Constrained Baseline, level 4.0, 4:2:0, 8-bit
Output #0, mpegts, to 'rist://232.0.0.1:6666?pkt_size=1490&buffer_size=10s':
  Metadata:
    encoder         : Lavf61.7.100
  Stream #0:0: Video: h264, yuv420p(tv, bt470bg/unknown/unknown, progressive), 1920x1080 [SAR 1:1 DAR 16:9], q=2-31, 30 fps, 90k tbn
      Metadata:
        encoder         : Lavc61.19.100 libx264
      Side data:
        cpb: bitrate max/min/avg: 0/0/0 buffer size: 0 vbv_delay: N/A
  Stream #0:1: Audio: aac (LC), 48000 Hz, stereo, fltp, 128 kb/s
      Metadata:
        encoder         : Lavc61.19.100 aac
[out#0/mpegts @ 0x3f451740] Error closing file: Generic error in an external librarypeed=1.05x    
[out#0/mpegts @ 0x3f451740] video:2343KiB audio:170KiB subtitle:0KiB other streams:0KiB global headers:0KiB muxing overhead: 5.840865%
frame=  316 fps= 31 q=23.0 Lsize=    2660KiB time=00:00:10.53 bitrate=2068.4kbits/s speed=1.05x    
[libx264 @ 0x3f439500] frame I:11    Avg QP:20.27  size: 29894
[libx264 @ 0x3f439500] frame P:305   Avg QP:22.50  size:  6789
[libx264 @ 0x3f439500] mb I  I16..4: 100.0%  0.0%  0.0%
[libx264 @ 0x3f439500] mb P  I16..4:  2.8%  0.0%  0.0%  P16..4:  3.6%  0.0%  0.0%  0.0%  0.0%    skip:93.5%
[libx264 @ 0x3f439500] coded y,uvDC,uvAC intra: 9.9% 16.2% 12.8% inter: 0.9% 2.9% 2.7%
[libx264 @ 0x3f439500] i16 v,h,dc,p: 67% 16% 17%  1%
[libx264 @ 0x3f439500] i8c dc,h,v,p: 72% 14% 14%  0%
[libx264 @ 0x3f439500] kb/s:1822.29
[aac @ 0x3f481680] Qavg: 448.378
Exiting normally, received signal 2.
```
Highlighting key output line:
```
Output #0, mpegts, to 'rist://232.0.0.1:6666?pkt_size=1490&buffer_size=10s':          <--- woot woot!
```
Thanks again,
Dave
