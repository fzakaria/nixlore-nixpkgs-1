From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hybridreverb2: 2.1.2 -> 2.1.2-unstable-2021-12-19
Date: Thu, 30 Nov 2023 23:53:03 +0000
Message-ID: <270612.c1834895915@nixpkgs.nixlore.dev>
In-Reply-To: <270612@nixpkgs.nixlore.dev>
References: <270612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270612#issuecomment-1834895915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `powerpc64le-linux` fails at the link step with

```
[100%] Linking CXX executable HybridReverb2
/nix/store/h95778yafh5r30krf7za56df2b0fnxcw-binutils-2.40/bin/ld: libjuce_graphics.a(include_juce_graphics.cpp.o): in function `juce::pnglibNamespace::png_read_filter_row(juce::pnglibNamespace::png_struct_def*, juce::pnglibNamespace::png_row_info_struct*, unsigned char*, unsigned char const*, int)':
include_juce_graphics.cpp:(.text+0x84038): undefined reference to `juce::pnglibNamespace::png_init_filter_functions_vsx(juce::pnglibNamespace::png_struct_def*, unsigned int)'
/nix/store/h95778yafh5r30krf7za56df2b0fnxcw-binutils-2.40/bin/ld: libjuce_graphics.a(include_juce_graphics.cpp.o): in function `juce::pnglibNamespace::png_read_row(juce::pnglibNamespace::png_struct_def*, unsigned char*, unsigned char*)':
include_juce_graphics.cpp:(.text+0x91218): undefined reference to `juce::pnglibNamespace::png_init_filter_functions_vsx(juce::pnglibNamespace::png_struct_def*, unsigned int)'
/nix/store/h95778yafh5r30krf7za56df2b0fnxcw-binutils-2.40/bin/ld: libjuce_graphics.a(include_juce_graphics.cpp.o): in function `juce::pnglibNamespace::png_push_process_row(juce::pnglibNamespace::png_struct_def*)':
include_juce_graphics.cpp:(.text+0x93614): undefined reference to `juce::pnglibNamespace::png_init_filter_functions_vsx(juce::pnglibNamespace::png_struct_def*, unsigned int)'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/HybridReverb2_Standalone.dir/build.make:135: HybridReverb2] Error 1
make[1]: *** [CMakeFiles/Makefile2:667: CMakeFiles/HybridReverb2_Standalone.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
