From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cardinal: add aarch64-darwin support
Date: Tue, 21 Jan 2025 09:37:31 +0000
Message-ID: <361468.c2604171351@nixpkgs.nixlore.dev>
In-Reply-To: <361468@nixpkgs.nixlore.dev>
References: <361468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361468#issuecomment-2604171351
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361468`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cardinal

## Build failure log

cardinal> /nix/store/cvl21fnjrwqcw59vkvhfdfl5w4d0xfaw-libcxx-19.1.6-dev/include/c++/v1/__type_traits/promote.h:32:18: error: static assertion failed due to requirement 'is_arithmetic<rack::simd::Vector<float, 4>>::value'
cardinal>    32 |   static_assert((is_arithmetic<_Args>::value && ...));
cardinal>       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~
cardinal> /nix/store/cvl21fnjrwqcw59vkvhfdfl5w4d0xfaw-libcxx-19.1.6-dev/include/c++/v1/complex:1110:47: note: in instantiation of template class 'std::__promote<rack::simd::Vector<float, 4>, int>' requested here
cardinal>  1110 | inline _LIBCPP_HIDE_FROM_ABI complex<typename __promote<_Tp, _Up>::type> pow(const complex<_Tp>& __x, const _Up& __y) {
cardinal>       |                                               ^
cardinal> MindMeldModular/src/MixMaster/AuxExpander.cpp:612:19: note: while substituting deduced template arguments into function template 'pow' [with _Tp = simd::float_4, _Up = int, $2 = (no value)]
cardinal>   612 |                                 globalSends = simd::pow<simd::float_4>(globalSends, GlobalConst::globalAuxSendScalingExponent);
cardinal>       |                                               ^
cardinal> Compiling MindMeldModular/src/PatchSet/MasterChannel.cpp
cardinal> Compiling MindMeldModular/src/PatchSet/PatchMaster.cpp
cardinal> Compiling MindMeldModular/src/PatchSet/PatchMasterBlank.cpp
cardinal> Compiling MindMeldModular/src/PatchSet/RouteMaster.cpp
cardinal> 1 error generated.
cardinal> make[1]: *** [Makefile:2590: ../build/plugins/MindMeldModular/src/MixMaster/AuxExpander.cpp.o] Error 1
cardinal> make[1]: *** Waiting for unfinished jobs....
cardinal> make[1]: Leaving directory '/private/tmp/nix-build-cardinal-24.12.drv-0/cardinal-24.12/plugins'
cardinal> make: *** [Makefile:190: plugins] Error 2
cardinal> make: *** Waiting for unfinished jobs....
cardinal> make[1]: Leaving directory '/private/tmp/nix-build-cardinal-24.12.drv-0/cardinal-24.12/plugins'
