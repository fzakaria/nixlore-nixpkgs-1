From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: remove option for external libcxx
Date: Thu, 30 May 2024 06:43:31 +0000
Message-ID: <315286.rc1620052781@nixpkgs.nixlore.dev>
In-Reply-To: <315286.rc1617699522@nixpkgs.nixlore.dev>
References: <315286@nixpkgs.nixlore.dev> <315286.rc1617699522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315286#discussion_r1620052781
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -124,33 +107,28 @@ stdenv.mkDerivation (rec {
> [...]
> +
> +  buildInputs = lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [ libunwind ];
> +
> +  # vanilla FreeBSD uses libcxxrt to provide the cxxabi functionality, where
> +  # nixpkgs is using the libc++abi bundled with LLVM.
> +  postInstall = lib.optionalString (stdenv.hostPlatform.isFreeBSD) ''
> +    ${lib.optionalString enableShared ''ln -s libc++abi.so $out/lib/libcxxrt.so''}
> +    ln -s libc++abi.a $out/lib/libcxxrt.a

so just running ` nm --defined-only --dynamic /lib/libcxxrt.so.1` on freebsd 14.0-RELEASE-p3 FreeBSD 14.0-RELEASE-p3 it looks like the following symbols are defined that are not included in `libc++abi` nix freebsd cross build.

libc++abi missing symbols
```python
{'_ZN10__cxxabiv116__enum_type_infoD0Ev',
 '_ZN10__cxxabiv116__enum_type_infoD1Ev',
 '_ZN10__cxxabiv116__enum_type_infoD2Ev',
 '_ZN10__cxxabiv117__array_type_infoD0Ev',
 '_ZN10__cxxabiv117__array_type_infoD1Ev',
 '_ZN10__cxxabiv117__array_type_infoD2Ev',
 '_ZN10__cxxabiv117__class_type_infoD0Ev',
 '_ZN10__cxxabiv117__class_type_infoD1Ev',
 '_ZN10__cxxabiv117__class_type_infoD2Ev',
 '_ZN10__cxxabiv117__pbase_type_infoD0Ev',
 '_ZN10__cxxabiv117__pbase_type_infoD1Ev',
 '_ZN10__cxxabiv117__pbase_type_infoD2Ev',
 '_ZN10__cxxabiv119__pointer_type_infoD0Ev',
 '_ZN10__cxxabiv119__pointer_type_infoD1Ev',
 '_ZN10__cxxabiv119__pointer_type_infoD2Ev',
 '_ZN10__cxxabiv120__function_type_infoD0Ev',
 '_ZN10__cxxabiv120__function_type_infoD1Ev',
 '_ZN10__cxxabiv120__function_type_infoD2Ev',
 '_ZN10__cxxabiv120__si_class_type_infoD0Ev',
 '_ZN10__cxxabiv120__si_class_type_infoD1Ev',
 '_ZN10__cxxabiv120__si_class_type_infoD2Ev',
 '_ZN10__cxxabiv121__vmi_class_type_infoD0Ev',
 '_ZN10__cxxabiv121__vmi_class_type_infoD1Ev',
 '_ZN10__cxxabiv121__vmi_class_type_infoD2Ev',
 '_ZN10__cxxabiv123__fundamental_type_infoD0Ev',
 '_ZN10__cxxabiv123__fundamental_type_infoD1Ev',
 '_ZN10__cxxabiv123__fundamental_type_infoD2Ev',
 '_ZN10__cxxabiv129__pointer_to_member_type_infoD0Ev',
 '_ZN10__cxxabiv129__pointer_to_member_type_infoD1Ev',
 '_ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev',
 '_ZN9pathscale13set_terminateEPFvvE',
 '_ZN9pathscale14set_unexpectedEPFvvE',
 '_ZN9pathscale29set_use_thread_local_handlersEb',
 '_ZNKSt9type_info10__do_catchEPKS_PPvj',
 '_ZNKSt9type_info11__do_upcastEPKN10__cxxabiv117__class_type_infoEPPv',
 '_ZNKSt9type_info14__is_pointer_pEv',
 '_ZNKSt9type_info15__is_function_pEv',
 '_ZNKSt9type_info4nameEv',
 '_ZNKSt9type_info6beforeERKS_',
 '_ZNKSt9type_infoeqERKS_',
 '_ZNKSt9type_infoneERKS_',
 '_ZNSt10bad_typeidC1ERKS_',
 '_ZNSt10bad_typeidC2ERKS_',
 '_ZNSt10bad_typeidaSERKS_',
 '_ZNSt20bad_array_new_lengthC1ERKS_',
 '_ZNSt20bad_array_new_lengthC2ERKS_',
 '_ZNSt20bad_array_new_lengthaSERKS_',
 '_ZNSt8bad_castC1ERKS_',
 '_ZNSt8bad_castC2ERKS_',
 '_ZNSt8bad_castaSERKS_',
 '_ZNSt9bad_allocC1ERKS_',
 '_ZNSt9bad_allocC2ERKS_',
 '_ZNSt9bad_allocaSERKS_',
 '_ZNSt9exceptionC1ERKS_',
 '_ZNSt9exceptionC1Ev',
 '_ZNSt9exceptionC2ERKS_',
 '_ZNSt9exceptionC2Ev',
 '_ZNSt9exceptionaSERKS_',
 '_ZNSt9type_infoC1ERKS_',
 '_ZNSt9type_infoC2ERKS_',
 '_ZNSt9type_infoaSERKS_',
 '_ZSt18uncaught_exceptionv',
 '_ZSt19uncaught_exceptionsv'}
```
and when looking at nix libcxxrt most symbols are included except for the following two
```python
{'_ZdaPvm', '_ZdlPvm'}
# operator delete[](void*, unsigned long), operator delete(void*, unsigned long)
```
so the libcxxrt included with nix has most symbols and the last two can easily be added

so it kind of seems to me that the path of least resistance given the symbol mismatch is to just stick with libcxxrt (which needs libcxx to be built with `-DDLIBCXX_ENABLE_NEW_DELETE_DEFINITIONS=ON` as noted in https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1605547523.
