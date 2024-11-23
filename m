From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindforger: 1.52.0 -> 2.0.0
Date: Sat, 23 Nov 2024 17:00:39 +0000
Message-ID: <314128.c2495540721@nixpkgs.nixlore.dev>
In-Reply-To: <314128@nixpkgs.nixlore.dev>
References: <314128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314128#issuecomment-2495540721
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation worked this time, looks like [there is](https://logs.ofborg.org/?attempt_id=6dd05986-2f22-410c-9315-577ba084bf58&key=nixos%2Fnixpkgs.314128) some error trying to build qtwebengine on Darwin:

```
error: builder for '/nix/store/sbxrgl9hsfjv4wyjslaacnb97ncl4k6j-qtwebengine-5.15.17.drv' failed with exit code 2;
       last 25 log lines:
       > 2 warnings generated.
       > [3118/23860] CXX obj/third_party/harfbuzz-ng/harfbuzz_source/hb-ft.o[K[Kalize.o
       > FAILED: obj/third_party/harfbuzz-ng/harfbuzz_source/hb-ft.o
       > /nix/store/bhqyl2380k1nhwxw58ki7k9rdgnks1bd-clang-wrapper-16.0.6/bin/clang++ -MMD -MF obj/third_party/harfbuzz-ng/harfbuzz_source/hb-ft.o.d -DHAVE_OT -DHAVE_FREETYPE -DHAVE_ICU -DHAVE_ICU_BUILTIN -DHAVE_INTEL_ATOMIC_PRIMITIVES -DHAVE_ROUNDF -DHB_NO_MMAP -DHB_NO_RESOURCE_FORK -DHB_NO_SUBSET_LAYOUT -DHB_NO_FALLBACK_SHAPE -DHB_NO_UCD -DHB_NO_METRICS -DHB_NO_WIN1256 -DU_DISABLE_VERSION_SUFFIX=0 -DOFFICIAL_BUILD -DTOOLKIT_QT -D_LIBCPP_HAS_NO_ALIGNED_ALLOCATION -DCR_XCODE_VERSION=0010 -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -DFT_CONFIG_MODULES_H=\"freetype-custom/freetype/config/ftmodule.h\" -DFT_CONFIG_OPTIONS_H=\"freetype-custom/freetype/config/ftoption.h\" -DPDFIUM_REQUIRED_MODULES -DCHROMIUM_RESTRICT_VISIBILITY -DU_USING_ICU_NAMESPACE=0 -DU_ENABLE_DYLOAD=0 -DUSE_CHROMIUM_ICU=1 -DU_ENABLE_TRACING=1 -DU_ENABLE_RESOURCE_TRACING=0 -DU_STATIC_IMPLEMENTATION -DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_FILE -DUCHAR_TYPE=uint16_t -Igen -I../../3rdparty/chromium -I../../3rdparty/chromium/third_party/freetype/include -I../../3rdparty/chromium/third_party/freetype/include/freetype-custom -I../../3rdparty/chromium/third_party/freetype/src/include -I../../3rdparty/chromium/third_party/harfbuzz-ng/src/src -I../../3rdparty/chromium/third_party/icu/source/common -I../../3rdparty/chromium/third_party/icu/source/i18n -fno-strict-aliasing -fstack-protector -Wno-unknown-attributes -Wno-unknown-pragmas -Wno-unknown-warning-option -fcolor-diagnostics -fmerge-all-constants -arch x86_64 -fno-omit-frame-pointer -g0 -isysroot ../../../../../../../nix/store/4nhcmnam6rp1w46hyfcizxh76rwism2l-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX13.3.sdk -mmacosx-version-min=10.13 -fvisibility=hidden -Wheader-hygiene -Wstring-conversion -Wtautological-overlap-compare -Wall -Wno-unused-variable -Wno-misleading-indentation -Wunguarded-availability -Wno-missing-field-initializers -Wno-unused-parameter -Wno-c++11-narrowing -Wno-unneeded-internal-declaration -Wno-undefined-var-template -Wno-psabi -Wno-ignored-pragma-optimize -Wno-implicit-int-float-conversion -Wno-final-dtor-non-final-class -Wno-builtin-assume-aligned-alignment -Wno-deprecated-copy -Wno-non-c-typedef-for-linkage -Wno-max-tokens -O3 -Wno-parentheses-equality -Wno-tautological-compare -Wno-thread-safety-attributes -Wno-undefined-bool-conversion -Wno-tautological-undefined-compare -std=c++14 -fno-trigraphs -Wno-trigraphs -stdlib=libc++ -fno-exceptions -fno-rtti -fvisibility-inlines-hidden -c ../../3rdparty/chromium/third_party/harfbuzz-ng/src/src/hb-ft.cc -o obj/third_party/harfbuzz-ng/harfbuzz_source/hb-ft.o
       > ../../3rdparty/chromium/third_party/harfbuzz-ng/src/src/hb-ft.cc:759:73: error: cast from 'void (*)(FT_Face)' (aka 'void (*)(FT_FaceRec_ *)') to 'FT_Generic_Finalizer' (aka 'void (*)(void *)') converts to incompatible function type [-Werror,-Wcast-function-type-strict]
       >   if (unlikely (!ft_face->generic.data || ft_face->generic.finalizer != (FT_Generic_Finalizer) hb_ft_face_finalize))
       >                                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../../3rdparty/chromium/third_party/harfbuzz-ng/src/src/hb.hh:234:46: note: expanded from macro 'unlikely'
       > #define unlikely(expr) (__builtin_expect (!!(expr), 0))
       >                                              ^~~~
       > ../../3rdparty/chromium/third_party/harfbuzz-ng/src/src/hb-ft.cc:765:34: error: cast from 'void (*)(FT_Face)' (aka 'void (*)(FT_FaceRec_ *)') to 'FT_Generic_Finalizer' (aka 'void (*)(void *)') converts to incompatible function type [-Werror,-Wcast-function-type-strict]
       >     ft_face->generic.finalizer = (FT_Generic_Finalizer) hb_ft_face_finalize;
       >                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../../3rdparty/chromium/third_party/harfbuzz-ng/src/src/hb-ft.cc:1035:32: error: cast from 'void (*)(FT_Face)' (aka 'void (*)(FT_FaceRec_ *)') to 'FT_Generic_Finalizer' (aka 'void (*)(void *)') converts to incompatible function type [-Werror,-Wcast-function-type-strict]
       >   ft_face->generic.finalizer = (FT_Generic_Finalizer) _release_blob;
       >                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 3 errors generated.
       > ninja: build stopped: subcommand failed.
       > make[3]: *** [Makefile.gn_run:390: run_ninja] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.15.17.drv-0/source/src/core'
       > make[2]: *** [Makefile:89: sub-gn_run-pro-make_first] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.15.17.drv-0/source/src/core'
       > make[1]: *** [Makefile:87: sub-core-make_first] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.15.17.drv-0/source/src'
       > make: *** [Makefile:56: sub-src-make_first] Error 2
       For full logs, run 'nix log /nix/store/sbxrgl9hsfjv4wyjslaacnb97ncl4k6j-qtwebengine-5.15.17.drv'.
error: 1 dependencies of derivation '/nix/store/9vzv23lq4n3rk2957h9hlyy6yvbg8k9h-mindforger-2.0.0.drv' failed to build
```

Seems to originate from some version of harfbuzz vendored with Bazel…

Following it through Github got me here : https://github.com/qt/qtwebengine-chromium/tree/4140e17e7f2935fcdd4816c4050e4d2eebda2be9/chromium/third_party/harfbuzz-ng
