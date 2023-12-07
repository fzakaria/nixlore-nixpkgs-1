From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-gcc-version: 12 -> 13 if stdenv.isAarch64
Date: Thu, 07 Dec 2023 16:13:02 +0000
Message-ID: <272674.c1845629762@nixpkgs.nixlore.dev>
In-Reply-To: <272674@nixpkgs.nixlore.dev>
References: <272674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272674#issuecomment-1845629762
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A libhwy
...
[66/137] Building CXX object CMakeFiles/shuffle4_test.dir/hwy/tests/shuffle4_test.cc.o
FAILED: CMakeFiles/shuffle4_test.dir/hwy/tests/shuffle4_test.cc.o 
/nix/store/vlyjcld1smalc4sgalddw5j73xgd5kn7-gcc-wrapper-13.2.0/bin/g++ -DHWY_STATIC_DEFINE -I/build/source -isystem /nix/store/4pcmwfklwmsh0sxcgvdlmyg8xcy1zm96-gtest-1.12.1-dev/include -O3 -DNDEBUG -fPIE -fvisibility=hidden -fvisibility-inlines-hidden -Wno-builtin-macro-redefined -D__DATE__=\"redacted\" -D__TIMESTAMP__=\"redacted\" -D__TIME__=\"redacted\" -fmerge-all-constants -Wall -Wextra -Wconversion -Wsign-conversion -Wvla -Wnon-virtual-dtor -fmath-errno -fno-exceptions -DHWY_IS_TEST=1 -MD -MT CMakeFiles/shuffle4_test.dir/hwy/tests/shuffle4_test.cc.o -MF CMakeFiles/shuffle4_test.dir/hwy/tests/shuffle4_test.cc.o.d -o CMakeFiles/shuffle4_test.dir/hwy/tests/shuffle4_test.cc.o -c /build/source/hwy/tests/shuffle4_test.cc
during GIMPLE pass: fre
/build/source/hwy/tests/shuffle4_test.cc: In static member function 'static void hwy::N_SVE::TestPer4LaneBlockShuffle::TestTblLookupPer4LaneBlkShuf(D, size_t, hwy::N_SVE::TFromD<D>*, hwy::N_SVE::TFromD<D>*) [with D = hwy::N_SVE::Simd<long int, 32, 0>]':
/build/source/hwy/tests/shuffle4_test.cc:222:1: internal compiler error: in const_unop, at fold-const.cc:1884
  222 | }  // namespace hwy
      | ^
0x1a0cec7 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, std::__va_list*, diagnostic_t)
        ???:0
0x1a0dafb internal_error(char const*, ...)
        ???:0
0x708d37 fancy_abort(char const*, int, char const*)
        ???:0
0xb1bea7 const_unop(tree_code, tree_node*, tree_node*)
        ???:0
0x1233aeb gimple_resimplify1(gimple**, gimple_match_op*, tree_node* (*)(tree_node*))
        ???:0
0x126bc97 gimple_simplify(gimple*, gimple_match_op*, gimple**, tree_node* (*)(tree_node*), tree_node* (*)(tree_node*))
        ???:0
0xb5a71b gimple_fold_stmt_to_constant_1(gimple*, tree_node* (*)(tree_node*), tree_node* (*)(tree_node*))
        ???:0
0xfbe15b visit_stmt(gimple*, bool) [clone .isra.0]
        ???:0
0xfbeccf process_bb(rpo_elim&, basic_block_def*, bool, bool, bool, bool, bool, bitmap_head*, bool)
        ???:0
0xfc0a87 do_rpo_vn_1(function*, edge_def*, bitmap_head*, bool, bool, vn_lookup_kind)
        ???:0
0xfc160b (anonymous namespace)::pass_fre::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
[67/137] Building CXX object CMakeFiles/compare_test.dir/hwy/tests/compare_test.cc.o
FAILED: CMakeFiles/compare_test.dir/hwy/tests/compare_test.cc.o 
```
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=110280 (fixed in GCC 13.2.1, 14.0)
