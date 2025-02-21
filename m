From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: shadered
Date: Fri, 21 Feb 2025 03:20:23 +0000
Message-ID: <383831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383831
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Add `pkgs.shadered` to NixOS system packages.
2. Attempt rebuild. See that the package is marked as broken.
3. Set `nixpkgs.config.allowBroken = true;`, to see the build error.
4. Rebuild.

### Can Hydra reproduce this build failure?

Hydra search returns error: 500 Internal Server Error

### Link to Hydra build job

Hydra search returns error: 500 Internal Server Error

### Relevant log output
```console
SHADERed> [ 26%] Building CXX object libs/glslang/glslang/CMakeFiles/MachineIndependent.dir/HLSL/hlslParseables.cpp.o
SHADERed> [ 26%] Linking CXX static library ../../lib/libIrrXML.a
SHADERed> [ 26%] Built target IrrXML
SHADERed> In file included from /build/source/libs/glslang/glslang/Include/Common.h:107,
SHADERed>                  from /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:68,
SHADERed>                  from /build/source/libs/glslang/glslang/MachineIndependent/pch.h:44,
SHADERed>                  from /build/source/build/libs/glslang/glslang/CMakeFiles/MachineIndependent.dir/cmake_pch.hxx:5,
SHADERed>                  from <command-line>:
SHADERed> In member function 'void glslang::pool_allocator<T>::construct(pointer, const T&) [with T = glslang::TParameter]',
SHADERed>     inlined from 'static std::__enable_if_t<((bool)__can_construct<_Alloc, _Tp, _Args ...>)> std::allocator_traits< <template-parameter-1-1> >::construct(_Alloc&, _Tp*, _Args&& ...) [with _Tp = glslang::TParameter; _Args = {const glslang::TParameter&}; _Alloc = glslang::pool_allocator<glslang::TParameter>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/alloc_traits.h:382:19,
SHADERed>     inlined from 'void std::vector<_Tp, _Alloc>::push_back(const value_type&) [with _Tp = glslang::TParameter; _Alloc = glslang::pool_allocator<glslang::TParameter>]' at /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_vector.h:1288:30,
SHADERed>     inlined from 'glslang::TFunction::TFunction(const glslang::TFunction&)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.cpp:378:29:
SHADERed> /build/source/libs/glslang/glslang/Include/PoolAlloc.h:298:47: warning: 'param' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>   298 |     void construct(pointer p, const T& val) { new ((void *)p) T(val); }
SHADERed>       |                                               ^~~~~~~~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.cpp: In copy constructor 'glslang::TFunction::TFunction(const glslang::TFunction&)':
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.cpp:377:20: note: 'param' declared here
SHADERed>   377 |         TParameter param;
SHADERed>       |                    ^~~~~
SHADERed> In file included from /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/vector:66,
SHADERed>                  from /build/source/libs/glslang/glslang/Include/Common.h:50:
SHADERed> In member function 'void std::vector<_Tp, _Alloc>::push_back(const value_type&) [with _Tp = glslang::TParameter; _Alloc = glslang::pool_allocator<glslang::TParameter>]',
SHADERed>     inlined from 'glslang::TFunction::TFunction(const glslang::TFunction&)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.cpp:378:29:
SHADERed> /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/stl_vector.h:1294:28: warning: 'param' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>  1294 |           _M_realloc_append(__x);
SHADERed>       |           ~~~~~~~~~~~~~~~~~^~~~~
SHADERed> In file included from /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/vector:72:
SHADERed> /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/vector.tcc: In copy constructor 'glslang::TFunction::TFunction(const glslang::TFunction&)':
SHADERed> /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/vector.tcc:581:7: note: by argument 2 of type 'const glslang::TParameter&' to 'void std::vector<_Tp, _Alloc>::_M_realloc_append(_Args&& ...) [with _Args = {const glslang::TParameter&}; _Tp = glslang::TParameter; _Alloc = glslang::pool_allocator<glslang::TParameter>]' declared here
SHADERed>   581 |       vector<_Tp, _Alloc>::
SHADERed>       |       ^~~~~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.cpp:377:20: note: 'param' declared here
SHADERed>   377 |         TParameter param;
SHADERed>       |                    ^~~~~
SHADERed> In file included from /build/source/libs/glslang/glslang/Include/intermediate.h:57,
SHADERed>                  from /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:69,
SHADERed>                  from /build/source/libs/glslang/glslang/MachineIndependent/pch.h:44,
SHADERed>                  from /build/source/build/libs/glslang/glslang/CMakeFiles/MachineIndependent.dir/cmake_pch.hxx:5,
SHADERed>                  from <command-line>:
SHADERed> In member function 'void glslang::TType::shallowCopy(const glslang::TType&)',
SHADERed>     inlined from 'glslang::TVariable::TVariable(const glslang::TString*, const glslang::TType&, bool)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:164:27,
SHADERed>     inlined from 'void glslang::TParseContext::addQualifierToExisting(const glslang::TSourceLoc&, glslang::TQualifier, const glslang::TString&)' at /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:8213:81:
SHADERed> /build/source/libs/glslang/glslang/Include/Types.h:1585:17: warning: 'blockNameType.glslang::TType::sampler' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>  1585 |         sampler = copyOf.sampler;
SHADERed>       |         ~~~~~~~~^~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp: In member function 'void glslang::TParseContext::addQualifierToExisting(const glslang::TSourceLoc&, glslang::TQualifier, const glslang::TString&)':
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:8212:15: note: 'blockNameType' declared here
SHADERed>  8212 |         TType blockNameType(EbtReference, blockType, identifier);
SHADERed>       |               ^~~~~~~~~~~~~
SHADERed> In member function 'void glslang::TType::shallowCopy(const glslang::TType&)',
SHADERed>     inlined from 'glslang::TVariable::TVariable(const glslang::TString*, const glslang::TType&, bool)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:164:27,
SHADERed>     inlined from 'void glslang::TParseContext::addQualifierToExisting(const glslang::TSourceLoc&, glslang::TQualifier, const glslang::TString&)' at /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:8213:81:
SHADERed> /build/source/libs/glslang/glslang/Include/Types.h:1599:24: warning: 'blockNameType.glslang::TType::typeParameters' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>  1599 |         typeParameters = copyOf.typeParameters;
SHADERed>       |         ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp: In member function 'void glslang::TParseContext::addQualifierToExisting(const glslang::TSourceLoc&, glslang::TQualifier, const glslang::TString&)':
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:8212:15: note: 'blockNameType.glslang::TType::typeParameters' was declared here
SHADERed>  8212 |         TType blockNameType(EbtReference, blockType, identifier);
SHADERed>       |               ^~~~~~~~~~~~~
SHADERed> In member function 'void glslang::TType::shallowCopy(const glslang::TType&)',
SHADERed>     inlined from 'glslang::TVariable::TVariable(const glslang::TString*, const glslang::TType&, bool)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:164:27,
SHADERed>     inlined from 'void glslang::TParseContext::addQualifierToExisting(const glslang::TSourceLoc&, glslang::TQualifier, const glslang::TString&)' at /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:8213:81:
SHADERed> /build/source/libs/glslang/glslang/Include/Types.h:1584:19: warning: 'blockNameType.glslang::TType::coopmat' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>  1584 |         basicType = copyOf.basicType;
SHADERed>       |         ~~~~~~~~~~^~~~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp: In member function 'void glslang::TParseContext::addQualifierToExisting(const glslang::TSourceLoc&, glslang::TQualifier, const glslang::TString&)':
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:8212:15: note: 'blockNameType.glslang::TType::coopmat' was declared here
SHADERed>  8212 |         TType blockNameType(EbtReference, blockType, identifier);
SHADERed>       |               ^~~~~~~~~~~~~
SHADERed> In member function 'void glslang::TType::shallowCopy(const glslang::TType&)',
SHADERed>     inlined from 'glslang::TVariable::TVariable(const glslang::TString*, const glslang::TType&, bool)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:164:27,
SHADERed>     inlined from 'void glslang::TParseContext::declareBlock(const glslang::TSourceLoc&, glslang::TTypeList&, const glslang::TString*, glslang::TArraySizes*)' at /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:7770:79:
SHADERed> /build/source/libs/glslang/glslang/Include/Types.h:1585:17: warning: 'blockNameType.glslang::TType::sampler' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>  1585 |         sampler = copyOf.sampler;
SHADERed>       |         ~~~~~~~~^~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp: In member function 'void glslang::TParseContext::declareBlock(const glslang::TSourceLoc&, glslang::TTypeList&, const glslang::TString*, glslang::TArraySizes*)':
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:7769:15: note: 'blockNameType' declared here
SHADERed>  7769 |         TType blockNameType(EbtReference, blockType, *blockName);
SHADERed>       |               ^~~~~~~~~~~~~
SHADERed> In member function 'void glslang::TType::shallowCopy(const glslang::TType&)',
SHADERed>     inlined from 'glslang::TVariable::TVariable(const glslang::TString*, const glslang::TType&, bool)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:164:27,
SHADERed>     inlined from 'void glslang::TParseContext::declareBlock(const glslang::TSourceLoc&, glslang::TTypeList&, const glslang::TString*, glslang::TArraySizes*)' at /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:7770:79:
SHADERed> /build/source/libs/glslang/glslang/Include/Types.h:1599:24: warning: 'blockNameType.glslang::TType::typeParameters' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>  1599 |         typeParameters = copyOf.typeParameters;
SHADERed>       |         ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp: In member function 'void glslang::TParseContext::declareBlock(const glslang::TSourceLoc&, glslang::TTypeList&, const glslang::TString*, glslang::TArraySizes*)':
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:7769:15: note: 'blockNameType.glslang::TType::typeParameters' was declared here
SHADERed>  7769 |         TType blockNameType(EbtReference, blockType, *blockName);
SHADERed>       |               ^~~~~~~~~~~~~
SHADERed> In member function 'void glslang::TType::shallowCopy(const glslang::TType&)',
SHADERed>     inlined from 'glslang::TVariable::TVariable(const glslang::TString*, const glslang::TType&, bool)' at /build/source/libs/glslang/glslang/MachineIndependent/SymbolTable.h:164:27,
SHADERed>     inlined from 'void glslang::TParseContext::declareBlock(const glslang::TSourceLoc&, glslang::TTypeList&, const glslang::TString*, glslang::TArraySizes*)' at /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:7770:79:
SHADERed> /build/source/libs/glslang/glslang/Include/Types.h:1584:19: warning: 'blockNameType.glslang::TType::coopmat' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
SHADERed>  1584 |         basicType = copyOf.basicType;
SHADERed>       |         ~~~~~~~~~~^~~~~~~~~~~~~~~~~~
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp: In member function 'void glslang::TParseContext::declareBlock(const glslang::TSourceLoc&, glslang::TTypeList&, const glslang::TString*, glslang::TArraySizes*)':
SHADERed> /build/source/libs/glslang/glslang/MachineIndependent/ParseHelper.cpp:7769:15: note: 'blockNameType.glslang::TType::coopmat' was declared here
SHADERed>  7769 |         TType blockNameType(EbtReference, blockType, *blockName);
SHADERed>       |               ^~~~~~~~~~~~~
SHADERed> [ 26%] Linking CXX static library ../../lib/libSpvGenTwoLib.a
SHADERed> [ 26%] Built target SpvGenTwoLib
SHADERed> [ 26%] Linking CXX static library libMachineIndependent.a
SHADERed> [ 26%] Built target MachineIndependent
SHADERed> make: *** [Makefile:136: all] Error 2
```
### Additional context

SHADERed seems to have been abandoned upstream.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250108.bffc22e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos-24.05"`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`

### Notify maintainers

@Scriptkiddi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383831
