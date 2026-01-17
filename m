From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Sat, 17 Jan 2026 22:12:28 +0000
Message-ID: <320616.c3764400891@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3764400891
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `gcc-15` the following seems to be enough to ICE `recog.cc`:
```c++
#pragma GCC aarch64 "arm_sve.h"
#pragma GCC target "+sve2+sve2-aes,+sve"
struct array {
  int _M_elems[2];
};
struct AlignedNDArray {
  AlignedNDArray(array);
};
static int Lanes() {
  int r = svcntd_pat(SV_ALL);
  return r;
}
struct VectorXoshiro {
  VectorXoshiro() : state_{{0, Lanes()}} {}
  AlignedNDArray state_;
};
void TestNextFixedNRandomUint64() { VectorXoshiro{}; }
```
```
$ LANG=С /nix/store/4hb4kljrm74zk0n86z9r7zm5p1b6w6fd-aarch64-unknown-linux-gnu-gcc-wrapper-15.2.0/bin/aarch64-unknown-linux-gnu-g++ -O2 -std=c++17    -c random_test.cc.cc -o bug.o
random_test.cc.cc: In function 'void TestNextFixedNRandomUint64()':
random_test.cc.cc:17:54: error: unrecognizable insn:
   17 | void TestNextFixedNRandomUint64() { VectorXoshiro{}; }
      |                                                      ^
(insn 5 2 6 2 (set (reg:DI 101 [ D.20386 ])
        (subreg:DI (const_vector:V2SI [
                    (const_int 0 [0])
                    (const_poly_int:SI [2, 2])
                ]) 0)) "random_test.cc.cc":14:21 -1
     (nil))
during RTL pass: vregs
random_test.cc.cc:17:54: internal compiler error: in extract_insn, at recog.cc:2882
0x233d5bb diagnostic_context::diagnostic_impl(rich_location*, diagnostic_metadata const*, diagnostic_option_id, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x234f3ba internal_error(char const*, ...)
        ???:0
0x835635 fancy_abort(char const*, int, char const*)
        ???:0
0x80ee17 _fatal_insn(char const*, rtx_def const*, char const*, int, char const*)
        ???:0
0x80ee36 _fatal_insn_not_found(rtx_def const*, char const*, int, char const*)
        ???:0
0x80e258 extract_insn(rtx_insn*) [clone .cold]
        ???:0
0xd36aba (anonymous namespace)::pass_instantiate_virtual_regs::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
```
`gcc-16` does not crash it any more. Probably got fixed. I'll try to find a fix.

But `gcc-16` can't build `libhwy` either for other reasons. Will need a separate investigation:
```
libhwy-aarch64-unknown-linux-gnu> FAILED: [code=1] CMakeFiles/highway_test.dir/hwy/highway_test.cc.o
libhwy-aarch64-unknown-linux-gnu> /nix/store/3f5fbdpkldzfgnxdrq6m1z0mf8xa5cwb-aarch64-unknown-linux-gnu-gcc-wrapper-16.0.1.99999999/bin/aarch64-unknown-linux-gnu-g++ -DHWY_STATIC_DEFINE -I/build/source -isystem /nix/store/dfr8kjraznpyp1rny0dpbgy8pj3gwcsd-gtest-aarch64-unknown-linux-gnu-1.17.0-dev/include -O3 -DNDEBUG -std=c++20 -fPIE -fvisibility=hidden -fvisibility-inlines-hidden -Wno-builtin-macro-redefined -D__DATE__=\"redacted\" -D__TIMESTAMP__=\"redacted\" -D__TIME__=\"redacted\" -fmerge-all-constants -Wall -Wextra -Wconversion -Wsign-conversion -Wvla -Wnon-virtual-dtor -Wcast-align -fmath-errno -fno-exceptions -Wno-psabi -DHWY_IS_TEST=1 -MD -MT CMakeFiles/highway_test.dir/hwy/highway_test.cc.o -MF CMakeFiles/highway_test.dir/hwy/highway_test.cc.o.d -o CMakeFiles/highway_test.dir/hwy/highway_test.cc.o -c /build/source/hwy/highway_test.cc
libhwy-aarch64-unknown-linux-gnu> In file included from /build/source/hwy/tests/test_util-inl.h:31,
libhwy-aarch64-unknown-linux-gnu>                  from /build/source/hwy/highway_test.cc:26,
libhwy-aarch64-unknown-linux-gnu>                  from /build/source/hwy/foreach_target.h:174,
libhwy-aarch64-unknown-linux-gnu>                  from /build/source/hwy/highway_test.cc:23:
libhwy-aarch64-unknown-linux-gnu> /build/source/hwy/tests/test_util.h: In function 'std::string hwy::TypeName(T, size_t) [with T = float16_t]':
libhwy-aarch64-unknown-linux-gnu> /build/source/hwy/tests/test_util.h:182:19: error: this operation requires the SVE ISA extension
libhwy-aarch64-unknown-linux-gnu>   182 |   detail::TypeName(detail::MakeTypeInfo<T>(), N, string100);
libhwy-aarch64-unknown-linux-gnu>       |   ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
