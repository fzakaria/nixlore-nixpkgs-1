From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.k3b
Date: Sat, 30 Nov 2024 19:07:47 +0000
Message-ID: <348919.c2509143866@nixpkgs.nixlore.dev>
In-Reply-To: <348919@nixpkgs.nixlore.dev>
References: <348919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348919#issuecomment-2509143866
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also having a build issue on `NixOS 24.11`

```
[ 44%] Building CXX object plugins/decoder/musepack/CMakeFiles/k3bmpcdecoder.dir/k3bmpcdecoder.cpp.o
/build/k3b-23.08.5/plugins/decoder/ffmpeg/k3bffmpegwrapper.cpp: In member function 'bool K3bFFMpegFile::open()':
/build/k3b-23.08.5/plugins/decoder/ffmpeg/k3bffmpegwrapper.cpp:143:26: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channels'
  143 |         d->codecContext->channels > 1;
      |                          ^~~~~~~~
/build/k3b-23.08.5/plugins/decoder/ffmpeg/k3bffmpegwrapper.cpp: In member function 'void K3bFFMpegFile::close()':
/build/k3b-23.08.5/plugins/decoder/ffmpeg/k3bffmpegwrapper.cpp:159:24: warning: 'int avcodec_close(AVCodecContext*)' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  159 |         ::avcodec_close(d->codecContext);
      |         ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
In file included from /build/k3b-23.08.5/plugins/decoder/ffmpeg/k3bffmpegwrapper.cpp:19:
/nix/store/z9mlh14zihwba8j93xz0p1v0i41magvg-ffmpeg-7.1-dev/include/libavcodec/avcodec.h:2398:5: note: declared here
 2398 | int avcodec_close(AVCodecContext *avctx);
      |     ^~~~~~~~~~~~~
/build/k3b-23.08.5/plugins/decoder/ffmpeg/k3bffmpegwrapper.cpp: In member function 'int K3bFFMpegFile::channels() const':
/build/k3b-23.08.5/plugins/decoder/ffmpeg/k3bffmpegwrapper.cpp:188:29: error: 'AVCodecContext' {aka 'struct AVCodecContext'} has no member named 'channels'
  188 |     return d->codecContext->channels;
      |                             ^~~~~~~~
make[2]: *** [plugins/decoder/ffmpeg/CMakeFiles/k3bffmpegdecoder.dir/build.make:110: plugins/decoder/ffmpeg/CMakeFiles/k3bffmpegdecoder.dir/k3bffmpegwrapper.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2027: plugins/decoder/ffmpeg/CMakeFiles/k3bffmpegdecoder.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 44%] Building CXX object plugins/decoder/mp3/CMakeFiles/k3bmaddecoder.dir/k3bmaddecoder.cpp.o
[ 44%] Building CXX object plugins/decoder/musepack/CMakeFiles/k3bmpcdecoder.dir/k3bmpcwrapper.cpp.o
[ 44%] Linking CXX shared module ../../../bin/k3b_plugins/k3bmaddecoder.so
[ 45%] Linking CXX shared module ../../../bin/k3b_plugins/k3bmpcdecoder.so
[ 45%] Built target k3bmaddecoder
[ 46%] Built target k3bmpcdecoder
[ 46%] Built target k3b_autogen
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/f6fszs452liy78wpcwq61r01vz7pwc4w-k3b-23.08.5.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/bgrpmh9wwcf521z5m3akzhw3smr4j2x1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wlfp11p1cy12pv54hxxkgqpvhh5bddn9-nixos-system-nixmac-24.11.709933.c71ad5c34d51.drv' failed to build
```

![Bildschirmfoto vom 2024-11-30 20-03-05](https://github.com/user-attachments/assets/995cd789-cce3-4681-981b-60b7a1595ab8)
