From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.ChemmineOB: fix compile error
Date: Sun, 27 Oct 2024 21:13:56 +0000
Message-ID: <351013.c2440176883@nixpkgs.nixlore.dev>
In-Reply-To: <351013@nixpkgs.nixlore.dev>
References: <351013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351013#issuecomment-2440176883
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on Linux, but failing on Darwin
```
m 31s
2s
2s
40s
2m 15s
2m 25s
/nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: note: '__binary_function' declared here
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
^
In file included from ChemmineOB.cpp:1581:
/nix/store/rcz5spinmx8j2cm3l4kc6qlbi7iijvla-openbabel-unstable-06-12-23/include/openbabel3/openbabel/bond.h:58:15: warning: 'Visit' is deprecated: Use OBBitVec objects instead to be fully thread-safe. [-Wdeprecated-declarations]
  class OBAPI OBBond: public OBBase
              ^
/nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/__memory/allocator.h:168:28: note: in implicit copy constructor for 'OpenBabel::OBBond' first required here
        ::new ((void*)__p) _Up(_VSTD::forward<_Args>(__args)...);
                           ^
/nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/__memory/allocator_traits.h:296:13: note: in instantiation of function template specialization 'std::allocator<OpenBabel::OBBond>::construct<OpenBabel::OBBond, const OpenBabel::OBBond &>' requested here
        __a.construct(__p, _VSTD::forward<_Args>(__args)...);
            ^
/nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/__memory/uninitialized_algorithms.h:553:31: note: in instantiation of function template specialization 'std::allocator_traits<std::allocator<OpenBabel::OBBond>>::construct<OpenBabel::OBBond, const OpenBabel::OBBond &, void>' requested here
    allocator_traits<_Alloc>::construct(__alloc, std::__to_address(__first2), *__first1);
                              ^
/nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/vector:1029:22: note: in instantiation of function template specialization 'std::__uninitialized_allocator_copy<std::allocator<OpenBabel::OBBond>, std::__wrap_iter<const OpenBabel::OBBond *>, std::__wrap_iter<const OpenBabel::OBBond *>, OpenBabel::OBBond *>' requested here
  __tx.__pos_ = std::__uninitialized_allocator_copy(__alloc(), __first, __last, __tx.__pos_);
                     ^
/nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/vector:1159:9: note: in instantiation of function template specialization 'std::vector<OpenBabel::OBBond>::__construct_at_end<std::__wrap_iter<const OpenBabel::OBBond *>, 0>' requested here
        __construct_at_end(__first, __last, __n);
        ^
ChemmineOB.cpp:2219:18: note: in instantiation of function template specialization 'std::vector<OpenBabel::OBBond>::vector<std::__wrap_iter<const OpenBabel::OBBond *>, 0>' requested here
      return new Sequence(vb, ve);
                 ^
ChemmineOB.cpp:3481:20: note: in instantiation of function template specialization 'swig::getslice<std::vector<OpenBabel::OBBond>, long>' requested here
      return swig::getslice(self, i, j);
                   ^
/nix/store/rcz5spinmx8j2cm3l4kc6qlbi7iijvla-openbabel-unstable-06-12-23/include/openbabel3/openbabel/bond.h:97:7: note: 'Visit' has been explicitly marked deprecated here
      OB_DEPRECATED_MSG("Use OBBitVec objects instead to be fully thread-safe.")
      ^
/nix/store/rcz5spinmx8j2cm3l4kc6qlbi7iijvla-openbabel-unstable-06-12-23/include/openbabel3/openbabel/babelconfig.h:38:38: note: expanded from macro 'OB_DEPRECATED_MSG'
    #define OB_DEPRECATED_MSG(msg) [[deprecated(msg)]]
                                     ^
46 warnings and 7 errors generated.
make: *** [/nix/store/zaz1hm676fmxcr131i6g0jqm4c00f8sk-R-4.4.1/lib/R/etc/Makeconf:202: ChemmineOB.o] Error 1
ERROR: compilation failed for package ‘ChemmineOB’
* removing ‘/nix/store/58i28j92pz11a212vjmxbcqsxz7lkn48-r-ChemmineOB-1.42.0/library/ChemmineOB’
error: builder for '/nix/store/6kv1fx3b6ywwyhgd7la1vki1gc75hj70-r-ChemmineOB-1.42.0.drv' failed with exit code 1;
       last 25 log lines:
       > /nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/__memory/uninitialized_algorithms.h:553:31: note: in instantiation of function template specialization 'std::allocator_traits<std::allocator<OpenBabel::OBBond>>::construct<OpenBabel::OBBond, const OpenBabel::OBBond &, void>' requested here
       >     allocator_traits<_Alloc>::construct(__alloc, std::__to_address(__first2), *__first1);
       >                               ^
       > /nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/vector:1029:22: note: in instantiation of function template specialization 'std::__uninitialized_allocator_copy<std::allocator<OpenBabel::OBBond>, std::__wrap_iter<const OpenBabel::OBBond *>, std::__wrap_iter<const OpenBabel::OBBond *>, OpenBabel::OBBond *>' requested here
       >   __tx.__pos_ = std::__uninitialized_allocator_copy(__alloc(), __first, __last, __tx.__pos_);
       >                      ^
       > /nix/store/z6r3bn5l51679pwkvh9nalp6c317z34m-libcxx-16.0.6-dev/include/c++/v1/vector:1159:9: note: in instantiation of function template specialization 'std::vector<OpenBabel::OBBond>::__construct_at_end<std::__wrap_iter<const OpenBabel::OBBond *>, 0>' requested here
       >         __construct_at_end(__first, __last, __n);
       >         ^
       > ChemmineOB.cpp:2219:18: note: in instantiation of function template specialization 'std::vector<OpenBabel::OBBond>::vector<std::__wrap_iter<const OpenBabel::OBBond *>, 0>' requested here
       >       return new Sequence(vb, ve);
       >                  ^
       > ChemmineOB.cpp:3481:20: note: in instantiation of function template specialization 'swig::getslice<std::vector<OpenBabel::OBBond>, long>' requested here
       >       return swig::getslice(self, i, j);
       >                    ^
       > /nix/store/rcz5spinmx8j2cm3l4kc6qlbi7iijvla-openbabel-unstable-06-12-23/include/openbabel3/openbabel/bond.h:97:7: note: 'Visit' has been explicitly marked deprecated here
       >       OB_DEPRECATED_MSG("Use OBBitVec objects instead to be fully thread-safe.")
       >       ^
       > /nix/store/rcz5spinmx8j2cm3l4kc6qlbi7iijvla-openbabel-unstable-06-12-23/include/openbabel3/openbabel/babelconfig.h:38:38: note: expanded from macro 'OB_DEPRECATED_MSG'
       >     #define OB_DEPRECATED_MSG(msg) [[deprecated(msg)]]
       >                                      ^
       > 46 warnings and 7 errors generated.
       > make: *** [/nix/store/zaz1hm676fmxcr131i6g0jqm4c00f8sk-R-4.4.1/lib/R/etc/Makeconf:202: ChemmineOB.o] Error 1
       > ERROR: compilation failed for package ‘ChemmineOB’
       > * removing ‘/nix/store/58i28j92pz11a212vjmxbcqsxz7lkn48-r-ChemmineOB-1.42.0/library/ChemmineOB’
       For full logs, run 'nix log /nix/store/6kv1fx3b6ywwyhgd7la1vki1gc75hj70-r-ChemmineOB-1.42.0.drv'.
error: 1 dependencies of derivation '/nix/store/xrbizm7m81wg4zwm7i6v92jd92m9lzp1-nix-shell.drv' failed to build 
```
