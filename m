From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Mon, 04 Dec 2023 16:14:35 +0000
Message-ID: <271313.c1838978640@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1838978640
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DontEatOreo can you come up with a reproduction step? It seems ok for me with, eg,:
> 
> ```shell
> nix shell --expr 'let pkgs=(builtins.getFlake "github:nixos/nixpkgs/90dfce28595ed4fe097e703838b63bca16c385dc").legacyPackages.aarch64-darwin; in (pkgs.ffmpeg.override {x264 = pkgs.x264.overrideAttrs (old: {postPatch = old.postPatch + pkgs.lib.optionalString (pkgs.stdenv.isDarwin) "substituteInPlace Makefile --replace \'$(if $(STRIP), $(STRIP) -x $@)\' \'$(if $(STRIP), $(STRIP) -S $@)\'";});}) ' -c ffmpeg -f rawvideo -r 30 -s 1920x1080 -i /dev/zero -f h264 -y /dev/null
> ```

Hmm weird, I don't have any issues using the nix shell `--expr command` you mentioned

```console
$ nix shell --expr 'let pkgs=(builtins.getFlake "github:nixos/nixpkgs/90dfce28595ed4fe097e703838b63bca16c385dc").legacyPackages.aarch64-darwin; in (pkgs.ffmpeg.override {x264 = pkgs.x264.overrideAttrs (old: {postPatch = old.postPatch + pkgs.lib.optionalString (pkgs.stdenv.isDarwin) "substituteInPlace Makefile --replace '\''$(if $(STRIP), $(STRIP) -x $@)'\'' '\''$(if $(STRIP), $(STRIP) -S $@)'\''";});}) ' -c ffmpeg -f rawvideo -r 30 -s 1920x1080 -i /dev/zero -f h264 -y /dev/null

ffmpeg version 6.0 Copyright (c) 2000-2023 the FFmpeg developers
  built with clang version 16.0.6
  configuration: --disable-static --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-6.0 --target_os=darwin --arch=aarch64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --enable-shared --enable-pic --disable-small --enable-runtime-cpudetect --disable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/kqb4918km91f7fh5is8bjzvx2934gdh2-ffmpeg-6.0-data/share/ffmpeg --enable-ffmpeg --disable-ffplay --enable-ffprobe --bindir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-6.0-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-postproc --enable-swresample --enable-swscale --libdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-6.0-lib/lib --incdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-6.0-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-6.0-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ffmpeg-6.0-doc/share/doc/ffmpeg --disable-alsa --enable-bzlib --disable-libcelt --disable-cuda --disable-cuda-llvm --enable-libdav1d --disable-libfdk-aac --disable-libflite --enable-fontconfig --enable-libfreetype --disable-frei0r --disable-libfribidi --disable-libgme --enable-gnutls --disable-libgsm --disable-ladspa --enable-libmp3lame --disable-libaom --enable-libass --disable-libbluray --disable-libbs2b --disable-libdc1394 --disable-libdrm --enable-iconv --disable-libjack --disable-libmfx --disable-libmodplug --disable-libmysofa --enable-libopus --disable-librsvg --enable-libsrt --enable-libssh --disable-libtensorflow --enable-libtheora --disable-libv4l2 --disable-v4l2-m2m --disable-vaapi --enable-vdpau --enable-libvorbis --disable-libvmaf --enable-libvpx --disable-libwebp --disable-xlib --disable-libxcb --disable-libxcb-shm --disable-libxcb-xfixes --disable-libxcb-shape --disable-libxml2 --enable-lzma --disable-cuvid --disable-nvdec --disable-nvenc --disable-openal --disable-opencl --disable-libopencore-amrnb --disable-opengl --disable-libopenh264 --disable-libopenjpeg --disable-libopenmpt --disable-libpulse --disable-librav1e --disable-libsvtav1 --disable-librtmp --enable-sdl2 --enable-libsoxr --enable-libspeex --disable-libvidstab --disable-libvo-amrwbenc --enable-libx264 --enable-libx265 --disable-libxavs --enable-libxvid --disable-libzmq --enable-libzimg --enable-zlib --disable-vulkan --disable-libglslang --disable-libsmbclient --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping --cc=clang --cxx=clang++
  libavutil      58.  2.100 / 58.  2.100
  libavcodec     60.  3.100 / 60.  3.100
  libavformat    60.  3.100 / 60.  3.100
  libavdevice    60.  1.100 / 60.  1.100
  libavfilter     9.  3.100 /  9.  3.100
  libswscale      7.  1.100 /  7.  1.100
  libswresample   4. 10.100 /  4. 10.100
  libpostproc    57.  1.100 / 57.  1.100
Input #0, rawvideo, from '/dev/zero':
  Duration: N/A, start: 0.000000, bitrate: 746496 kb/s
  Stream #0:0: Video: rawvideo (I420 / 0x30323449), yuv420p, 1920x1080, 746496 kb/s, 30 tbr, 30 tbn
Stream mapping:
  Stream #0:0 -> #0:0 (rawvideo (native) -> h264 (libx264))
Press [q] to stop, [?] for help
[libx264 @ 0x12fe07860] using cpu capabilities: ARMv8 NEON
[libx264 @ 0x12fe07860] profile High, level 4.0, 4:2:0, 8-bit
Output #0, h264, to '/dev/null':
  Metadata:
    encoder         : Lavf60.3.100
  Stream #0:0: Video: h264, yuv420p(progressive), 1920x1080, q=2-31, 30 fps, 30 tbn
    Metadata:
      encoder         : Lavc60.3.100 libx264
    Side data:
      cpb: bitrate max/min/avg: 0/0/0 buffer size: 0 vbv_delay: N/A
frame=640845 fps=480 q=-1.0 Lsize=   45271kB time=05:56:01.40 bitrate=  17.4kbits/s speed=  16x
video:45271kB audio:0kB subtitle:0kB other streams:0kB global headers:0kB muxing overhead: 0.000000%
[libx264 @ 0x12fe07860] frame I:2564  Avg QP: 7.00  size:   469
[libx264 @ 0x12fe07860] frame P:161493 Avg QP:10.06  size:    77
[libx264 @ 0x12fe07860] frame B:476788 Avg QP:13.67  size:    69
[libx264 @ 0x12fe07860] consecutive B-frames:  0.8%  0.0%  0.0% 99.2%
[libx264 @ 0x12fe07860] mb I  I16..4: 100.0%  0.0%  0.0%
[libx264 @ 0x12fe07860] mb P  I16..4:  0.0%  0.0%  0.0%  P16..4:  0.0%  0.0%  0.0%  0.0%  0.0%    skip:100.0%
[libx264 @ 0x12fe07860] mb B  I16..4:  0.0%  0.0%  0.0%  B16..8:  0.0%  0.0%  0.0%  direct: 0.0%  skip:100.0%
[libx264 @ 0x12fe07860] 8x8 transform intra:0.0%
[libx264 @ 0x12fe07860] coded y,uvDC,uvAC intra: 0.0% 0.0% 0.0% inter: 0.0% 0.0% 0.0%
[libx264 @ 0x12fe07860] i16 v,h,dc,p: 99%  0%  1%  0%
[libx264 @ 0x12fe07860] i8c dc,h,v,p: 100%  0%  0%  0%
[libx264 @ 0x12fe07860] Weighted P-Frames: Y:0.0% UV:0.0%
[libx264 @ 0x12fe07860] kb/s:17.36
Exiting normally, received signal 2.
```

> can you come up with a reproduction step?

Maybe I didn't apply the patch properly? Well the way I did is to have this:

> Amazing, thank you. In case it helps anyone who'd like a fix in the meantime, here's a drop-in alternative:
> 
> ```nix
> (pkgs.ffmpeg.override {
>   x264 = pkgs.x264.overrideAttrs (old: {
>     postPatch = old.postPatch
>       + pkgs.lib.optionalString (pkgs.stdenv.isDarwin) ''
>         substituteInPlace Makefile --replace '$(if $(STRIP), $(STRIP) -x $@)' '$(if $(STRIP), $(STRIP) -S $@)'
>       '';
>   });
> })
> ```

in my `environment.systemPackages`

```diff
@@ -3,7 +3,15 @@
     systemPackages = with pkgs; [
       # CLI Tools
       # Video Related
-      ffmpeg_6-full
+      (pkgs.ffmpeg.override {
+        x264 = pkgs.x264.overrideAttrs (old: {
+          postPatch =
+            old.postPatch
+            + pkgs.lib.optionalString (pkgs.stdenv.isDarwin) ''
+              substituteInPlace Makefile --replace '$(if $(STRIP), $(STRIP) -x $@)' '$(if $(STRIP), $(STRIP) -S $@)'
+            '';
+        });
+      })
       yt-dlp # Video Downloader
```
