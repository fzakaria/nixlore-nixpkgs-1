From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio-for-platform: init at 2023.1.1.19
Date: Wed, 22 Nov 2023 03:47:36 +0000
Message-ID: <269108.c1822044141@nixpkgs.nixlore.dev>
In-Reply-To: <269108@nixpkgs.nixlore.dev>
References: <269108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269108#issuecomment-1822044141
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with a local checkout of LineageOS 20 and functionality like adding subprojects and code autocomplete work correctly.

However, during a Soong sync I am seeing these errors:
```
prebuilts/clang/host/linux-x86/clang-r450784d/bin/clang++.real: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```
```
FAILED: out/soong/.intermediates/frameworks/base/tests/CanvasCompare/CanvasCompare-rscript/gen/CanvasCompare.res.zip out/soong/.intermediates/frameworks/base/tests/CanvasCompare/CanvasCompare-rscript/gen/CanvasCompare.srcjar
out/host/linux-x86/bin/sbox --sandbox-path out/soong/.temp --output-dir out/soong/.intermediates/frameworks/base/tests/CanvasCompare/CanvasCompare-rscript/gen --manifest out/soong/.intermediates/frameworks/base/tests/CanvasCompare/CanvasCompare-rscript/genrule.sbox.textproto
The failing command was run inside an sbox sandbox in temporary directory
out/soong/.temp/sbox/c7603a3277e04d500de513a7e486813cf2376486
The failing command line can be found in
out/soong/.temp/sbox/c7603a3277e04d500de513a7e486813cf2376486/sbox_command.0.bash
out/soong/.temp/sbox/c7603a3277e04d500de513a7e486813cf2376486/tools/out/bin/llvm-rs-cc: error while loading shared libraries: libncurses.so.5: cannot open shared object file: No such file or directory
```

Adding `zlib.dev` and `ncurses5.dev` to the LD_LIBRARY_PATH section did not fix the issue.

 
It's possible that running ASfP inside a FHS shell such as https://nixos.wiki/wiki/Android#Building_Android_on_NixOS should successfully provide these dependencies, however I didn't test that yet. I'm also unsure, since it's essentially a compilation dependency, if we should try to provide these in the standalone ASfP derivation or if the assumption is that this will always be run from inside a shell like the one linked above that provides all compilation dependencies needed.

I guess this question also applies to the 4 Soong dependencies already added as well.
