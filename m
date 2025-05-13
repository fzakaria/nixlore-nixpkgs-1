From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.13
Date: Tue, 13 May 2025 20:59:59 +0000
Message-ID: <377614.c2877929901@nixpkgs.nixlore.dev>
In-Reply-To: <377614@nixpkgs.nixlore.dev>
References: <377614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377614#issuecomment-2877929901
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > is this still being worked on? are there any blocking problems to get this out of a draft?
> 
> Hi,
> 
> Yes, I'm having trouble finalizing the compilation.
> 
> ```
> FAILED: src/app/CMakeFiles/app-lib.dir/commands/cmd_show.cpp.o 
> /nix/store/f16xdvddql4q386incjvxcys4g4dcavj-clang-wrapper-19.1.7/bin/clang++ -DCLIP_ENABLE_IMAGE=1 -DENABLE_DATA_RECOVERY -DENABLE_NEWS -DENABLE_SAVE -DENABLE_SCRIPTING -DENABLE_WEBSOCKET -DFMT_SHARED -DHAVE_CONFIG_H -DHAVE_CONFIG_OVERRIDE_H=1 -DIXWEBSOCKET_USE_ZLIB -DLAF_LINUX -DLAF_SKIA -DLAF_WITH_CLIP -DLAF_WITH_REGION -DLIBARCHIVE_STATIC -DLUA_FLOORN2I=F2Ifloor -DLUA_USE_LINUX=1 -DNDEBUG -DPNG_NO_MMX_CODE -DSK_ALLOW_STATIC_GLOBAL_INITIALIZERS=1 -DSK_BUILD_FOR_UNIX -DSK_ENABLE_SKSL=1 -DSK_GAMMA_APPLY_TO_A8 -DSK_GAMMA_SRGB -DSK_GL=1 -DSK_INTERNAL -DSK_R32_SHIFT=16 -DSK_SCALAR_TO_FLOAT_EXCLUDED -DSK_SUPPORT_GPU=1 -I/build/source/third_party/TinyEXIF -I/nix/store/dkljk9vsk9yf5r8x53ph3yfppag8ix56-pixman-0.44.2/include/pixman-1 -I/build/source/third_party/simpleini -I/build/source/src/observable -I/nix/store/qhjihbfx6pvj6yarz4dz145k4q7k0p17-freetype-2.13.3-dev/include/freetype2 -I/nix/store/639h6486i8n15i4ijsvjk3cdsnp7kx5r-harfbuzz-10.2.0-dev/include/harfbuzz -I/build/source/build/src/app -I/build/source/third_party/lua -I/build/source/third_party/IXWebSocket -I/build/source/laf -I/build/source/build/laf -I/build/source/src -I/build/source/src/doc/.. -I/nix/store/2jbf4jk9vs7v71navv10wm7jmg1dqkx7-skia-aseprite-m102-861e4743af -I/build/source/src/fixmath/.. -I/build/source/third_party/cityhash/src -I/build/source/src/dio/.. -I/build/source/src/observable/. -I/build/source/third_party/json11 -I/build/source/third_party/libarchive/libarchive -I/build/source/third_party/tinyexpr -I/build/source/third_party/qoi -Wall -Wno-switch -Wimplicit-fallthrough -O3 -DNDEBUG -std=c++17   -Wno-sign-compare -MD -MT src/app/CMakeFiles/app-lib.dir/commands/cmd_show.cpp.o -MF src/app/CMakeFiles/app-lib.dir/commands/cmd_show.cpp.o.d -o src/app/CMakeFiles/app-lib.dir/commands/cmd_show.cpp.o -c /build/source/src/app/commands/cmd_show.cpp
> /build/source/src/app/commands/cmd_show.cpp:150:26: error: no member named 'ShowBrushPreviewInPreview' in 'app::gen::CommandId'
>   150 |     : Command(CommandId::ShowBrushPreviewInPreview(), CmdUIOnlyFlag)
> ```
> 
> Best Regards

I think I had solved this particular problem when I was preparing code for a PR before seeing this existing one.  IIRC the solution was to unpack the translation strings in a way that didn't remove the existing English strings.

_Edit:_
In case there's other useful tidbits, here's the changes I had made: https://github.com/NixOS/nixpkgs/compare/master...rummik:nixpkgs:aseprite-1.3.13
