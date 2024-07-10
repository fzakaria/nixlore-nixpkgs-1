From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: init at 124-unstable-2024-05-22
Date: Wed, 10 Jul 2024 14:06:55 +0000
Message-ID: <325871.c2220610016@nixpkgs.nixlore.dev>
In-Reply-To: <325871@nixpkgs.nixlore.dev>
References: <325871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325871#issuecomment-2220610016
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error from darwin:
```
error: builder for '/nix/store/8xh0ayff2s5qrgvifjcgbxbccddlqp42-skia-124-unstable-2024-05-22.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED: obj/src/gpu/gpu_shared.MutableTextureState.o
       > c++ -MD -MF obj/src/gpu/gpu_shared.MutableTextureState.o.d -DNDEBUG -DSK_CODEC_DECODES_BMP -DSK_CODEC_DECODES_WBMP -DSKIA_DLL -DSK_ENABLE_PRECOMPILE -DSK_ASSUME_GL=1 -DSK_GANESH -DSK_DISABLE_TRACING -DSK_USE_PERFETTO -DSK_ENABLE_API_AVAILABLE -DSK_GAMMA_APPLY_TO_A8 -DSK_ENABLE_AVX512_OPTS -DSKIA_IMPLEMENTATION=1 -I.. -Wno-attributes -ffp-contract=off -fstrict-aliasing -fPIC -fvisibility=hidden -march=armv7-a -mfpu=neon -mthumb -isysroot /nix/store/12rrl7arpahm7l708pvg1ly247sc0djg-SDKs/MacOSX11.0.sdk -target x86_64-apple-macos10.13 -O3 -I/nix/store/lha2hfsmgz1a5yrscpqaq9yfphjvi1g7-harfbuzz-icu-8.4.0-dev/include/harfbuzz -std=c++17 -fvisibility-inlines-hidden -fno-exceptions -fno-rtti -c ../src/gpu/MutableTextureState.cpp -o obj/src/gpu/gpu_shared.MutableTextureState.o
       > clang-16: warning: overriding '-mmacos-version-min=11.0' option with '-target x86_64-apple-macos10.13' [-Woverriding-t-option]
       > clang-16: error: unsupported argument 'armv7-a' to option '-march='
       > [8/1004] compile ../src/gpu/PipelineUtils.cpp
       > FAILED: obj/src/gpu/gpu_shared.PipelineUtils.o
       > c++ -MD -MF obj/src/gpu/gpu_shared.PipelineUtils.o.d -DNDEBUG -DSK_CODEC_DECODES_BMP -DSK_CODEC_DECODES_WBMP -DSKIA_DLL -DSK_ENABLE_PRECOMPILE -DSK_ASSUME_GL=1 -DSK_GANESH -DSK_DISABLE_TRACING -DSK_USE_PERFETTO -DSK_ENABLE_API_AVAILABLE -DSK_GAMMA_APPLY_TO_A8 -DSK_ENABLE_AVX512_OPTS -DSKIA_IMPLEMENTATION=1 -I.. -Wno-attributes -ffp-contract=off -fstrict-aliasing -fPIC -fvisibility=hidden -march=armv7-a -mfpu=neon -mthumb -isysroot /nix/store/12rrl7arpahm7l708pvg1ly247sc0djg-SDKs/MacOSX11.0.sdk -target x86_64-apple-macos10.13 -O3 -I/nix/store/lha2hfsmgz1a5yrscpqaq9yfphjvi1g7-harfbuzz-icu-8.4.0-dev/include/harfbuzz -std=c++17 -fvisibility-inlines-hidden -fno-exceptions -fno-rtti -c ../src/gpu/PipelineUtils.cpp -o obj/src/gpu/gpu_shared.PipelineUtils.o
       > clang-16: warning: overriding '-mmacos-version-min=11.0' option with '-target x86_64-apple-macos10.13' [-Woverriding-t-option]
       > clang-16: error: unsupported argument 'armv7-a' to option '-march='
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix-store -l /nix/store/8xh0ayff2s5qrgvifjcgbxbccddlqp42-skia-124-unstable-2024-05-22.drv'.
error: 1 dependencies of derivation '/nix/store/xvvwhcl9572fhc5q8w4dzxn61lhg2yz1-review-shell.drv' failed to build
```

`armv7-a` seems wrong? Maybe darwin support should come post-merge?
