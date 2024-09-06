From: "urioTV" <urioTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: shadps4
Date: Fri, 06 Sep 2024 21:42:42 +0000
Message-ID: <339617.c2334849298@nixpkgs.nixlore.dev>
In-Reply-To: <339617@nixpkgs.nixlore.dev>
References: <339617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339617#issuecomment-2334849298
X-GitHub-Login: urioTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I'm trying to make it build but I have some problems.

I create devShell with those packages:

```nix
devShells.${system} = {
        default = pkgs.mkShell {
          buildInputs = [
            pkgs.git
            pkgs.cmake
            pkgs.gnumake
            pkgs.alsaLib
            pkgs.pulseaudio
            pkgs.openal
            pkgs.zlib
            pkgs.libedit
            pkgs.vulkan-loader
            # pkgs.systemd.libudev
            pkgs.libevdev
            pkgs.SDL2
            pkgs.jack2
            pkgs.sndio
            pkgs.xorg.libXext
            pkgs.xorg.libX11
            pkgs.spirv-tools
            pkgs.vulkan-utility-libraries
            pkgs.mesa
            pkgs.vulkan-validation-layers
            pkgs.ffmpeg_7-full
          ];

          # Optional shell hooks or prebuild steps
          shellHook = ''
            echo "Entering development shell for shadPS4 emulator"
          '';
        };
      };
```

However it builds to this point:

```
 88%] Building CXX object CMakeFiles/shadps4.dir/src/core/linker.cpp.o
In file included from /home/urio/Projects/shadps4-nix/shadPS4/src/common/assert.h:7,
                 from /home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_common.h:8,
                 from /home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.h:7,
                 from /home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp:4:
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp: In member function ‘Libraries::AvPlayer::AvPlayerSource::AVFramePtr Libraries::AvPlayer::AvPlayerSource::ConvertVideoFrame(const AVFrame&)’:
/home/urio/Projects/shadps4-nix/shadPS4/externals/ffmpeg-core/include/libavutil/error.h:122:58: error: taking address of temporary array
  122 |     av_make_error_string((char[AV_ERROR_MAX_STRING_SIZE]){0}, AV_ERROR_MAX_STRING_SIZE, errnum)
      |                                                          ^~~
/home/urio/Projects/shadps4-nix/shadPS4/src/common/logging/log.h:66:32: note: in definition of macro ‘LOG_ERROR’
   66 |                                __VA_ARGS__)
      |                                ^~~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp:518:66: note: in expansion of macro ‘av_err2str’
  518 |         LOG_ERROR(Lib_AvPlayer, "Could not convert to NV12: {}", av_err2str(res));
      |                                                                  ^~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp: In member function ‘void Libraries::AvPlayer::AvPlayerSource::VideoDecoderThread(std::stop_token)’:
/home/urio/Projects/shadps4-nix/shadPS4/externals/ffmpeg-core/include/libavutil/error.h:122:58: error: taking address of temporary array
  122 |     av_make_error_string((char[AV_ERROR_MAX_STRING_SIZE]){0}, AV_ERROR_MAX_STRING_SIZE, errnum)
      |                                                          ^~~
/home/urio/Projects/shadps4-nix/shadPS4/src/common/logging/log.h:66:32: note: in definition of macro ‘LOG_ERROR’
   66 |                                __VA_ARGS__)
      |                                ^~~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp:604:23: note: in expansion of macro ‘av_err2str’
  604 |                       av_err2str(res));
      |                       ^~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/externals/ffmpeg-core/include/libavutil/error.h:122:58: error: taking address of temporary array
  122 |     av_make_error_string((char[AV_ERROR_MAX_STRING_SIZE]){0}, AV_ERROR_MAX_STRING_SIZE, errnum)
      |                                                          ^~~
/home/urio/Projects/shadps4-nix/shadPS4/src/common/logging/log.h:66:32: note: in definition of macro ‘LOG_ERROR’
   66 |                                __VA_ARGS__)
      |                                ^~~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp:623:31: note: in expansion of macro ‘av_err2str’
  623 |                               av_err2str(res));
      |                               ^~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp: In member function ‘Libraries::AvPlayer::AvPlayerSource::AVFramePtr Libraries::AvPlayer::AvPlayerSource::ConvertAudioFrame(const AVFrame&)’:
/home/urio/Projects/shadps4-nix/shadPS4/externals/ffmpeg-core/include/libavutil/error.h:122:58: error: taking address of temporary array
  122 |     av_make_error_string((char[AV_ERROR_MAX_STRING_SIZE]){0}, AV_ERROR_MAX_STRING_SIZE, errnum)
      |                                                          ^~~
/home/urio/Projects/shadps4-nix/shadPS4/src/common/logging/log.h:66:32: note: in definition of macro ‘LOG_ERROR’
   66 |                                __VA_ARGS__)
      |                                ^~~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp:667:66: note: in expansion of macro ‘av_err2str’
  667 |         LOG_ERROR(Lib_AvPlayer, "Could not convert to NV12: {}", av_err2str(res));
      |                                                                  ^~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp: In member function ‘void Libraries::AvPlayer::AvPlayerSource::AudioDecoderThread(std::stop_token)’:
/home/urio/Projects/shadps4-nix/shadPS4/externals/ffmpeg-core/include/libavutil/error.h:122:58: error: taking address of temporary array
  122 |     av_make_error_string((char[AV_ERROR_MAX_STRING_SIZE]){0}, AV_ERROR_MAX_STRING_SIZE, errnum)
      |                                                          ^~~
/home/urio/Projects/shadps4-nix/shadPS4/src/common/logging/log.h:66:32: note: in definition of macro ‘LOG_ERROR’
   66 |                                __VA_ARGS__)
      |                                ^~~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp:723:23: note: in expansion of macro ‘av_err2str’
  723 |                       av_err2str(res));
      |                       ^~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/externals/ffmpeg-core/include/libavutil/error.h:122:58: error: taking address of temporary array
  122 |     av_make_error_string((char[AV_ERROR_MAX_STRING_SIZE]){0}, AV_ERROR_MAX_STRING_SIZE, errnum)
      |                                                          ^~~
/home/urio/Projects/shadps4-nix/shadPS4/src/common/logging/log.h:66:32: note: in definition of macro ‘LOG_ERROR’
   66 |                                __VA_ARGS__)
      |                                ^~~~~~~~~~~
/home/urio/Projects/shadps4-nix/shadPS4/src/core/libraries/avplayer/avplayer_source.cpp:744:31: note: in expansion of macro ‘av_err2str’
  744 |                               av_err2str(res));
      |                               ^~~~~~~~~~
```

From what I understand there is some problem with ffmpeg. On shadPS4 github I've that someone on old Linux Mint had similar problem. 

Right now I'm stuck. If someone knows how to fix it It would be helpful. If it's the same case as on Linux Mint it's something with dependencies.
