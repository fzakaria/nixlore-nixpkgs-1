From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.zig
Date: Sun, 08 Jun 2025 15:26:28 +0000
Message-ID: <415047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415047
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```bash
env NIX_PATH=nixpkgs=channel:nixpkgs-unstable nix-build -A pkgsStatic.zig '<nixpkgs>'
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

[`nix log /nix/store/7wz2iqwxb7pmzrns42r7zcqkk3bfh48l-zig-static-x86_64-unknown-linux-musl-0.14.1.drv`](https://github.com/user-attachments/files/20645077/zig-static-x86_64-unknown-linux-musl-0.14.1.log)

Last few lines of log (truncated for GitHub Issues character limit)
```console
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x8/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Timer.cpp.o): in function `llvm::format_object<double, double>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJddEE7snprintEPcj[_ZNK4llvm13format_objectIJddEE7snprintEPcj]+0x28): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(VirtualFileSystem.cpp.o): in function `llvm::vfs::recursive_directory_iterator::recursive_directory_iterator(llvm::vfs::FileSystem&, llvm::Twine const&, std::error_code&)':
(.text._ZN4llvm3vfs28recursive_directory_iteratorC2ERNS0_10FileSystemERKNS_5TwineERSt10error_code+0xbf): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3vfs28recursive_directory_iteratorC2ERNS0_10FileSystemERKNS_5TwineERSt10error_code+0x18b): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(VirtualFileSystem.cpp.o): in function `std::_Sp_counted_ptr_inplace<llvm::vfs::detail::RecDirIterState, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>::_M_dispose()':
(.text._ZNSt23_Sp_counted_ptr_inplaceIN4llvm3vfs6detail15RecDirIterStateESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv[_ZNSt23_Sp_counted_ptr_inplaceIN4llvm3vfs6detail15RecDirIterStateESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv]+0x58): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(VirtualFileSystem.cpp.o): in function `std::_Sp_counted_ptr_inplace<(anonymous namespace)::CombiningDirIterImpl, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>::_M_dispose()':
(.text._ZNSt23_Sp_counted_ptr_inplaceIN12_GLOBAL__N_120CombiningDirIterImplESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv+0xd8): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(VirtualFileSystem.cpp.o): in function `(anonymous namespace)::CombiningDirIterImpl::~CombiningDirIterImpl()':
(.text._ZN12_GLOBAL__N_120CombiningDirIterImplD2Ev+0xd8): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(VirtualFileSystem.cpp.o):(.text._ZN12_GLOBAL__N_120CombiningDirIterImplD0Ev+0xdc): more undefined references to `__libc_single_threaded' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(raw_ostream.cpp.o): in function `llvm::raw_ostream::write_uuid(unsigned char const*)':
(.text._ZN4llvm11raw_ostream10write_uuidEPKh+0x7f): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm11raw_ostream10write_uuidEPKh+0x105): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(raw_ostream.cpp.o): in function `llvm::raw_ostream::operator<<(llvm::format_object_base const&)':
(.text._ZN4llvm11raw_ostreamlsERKNS_18format_object_baseE+0x72): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm11raw_ostreamlsERKNS_18format_object_baseE+0x170): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Path.cpp.o): in function `llvm::sys::fs::openFileForRead(llvm::Twine const&, int&, llvm::sys::fs::OpenFlags, llvm::SmallVectorImpl<char>*) [clone .part.0]':
(.text._ZN4llvm3sys2fs15openFileForReadERKNS_5TwineERiNS1_9OpenFlagsEPNS_15SmallVectorImplIcEE.part.0+0x87): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3sys2fs15openFileForReadERKNS_5TwineERiNS1_9OpenFlagsEPNS_15SmallVectorImplIcEE.part.0+0x11d): undefined reference to `__realpath_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Path.cpp.o): in function `llvm::sys::fs::getMainExecutable[abi:cxx11](char const*, void*)':
(.text._ZN4llvm3sys2fs17getMainExecutableB5cxx11EPKcPv+0x215): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3sys2fs17getMainExecutableB5cxx11EPKcPv+0x23a): undefined reference to `__realpath_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3sys2fs17getMainExecutableB5cxx11EPKcPv+0x411): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3sys2fs17getMainExecutableB5cxx11EPKcPv+0x432): undefined reference to `__realpath_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Path.cpp.o): in function `llvm::sys::fs::real_path(llvm::Twine const&, llvm::SmallVectorImpl<char>&, bool) [clone .part.0] [clone .constprop.0]':
(.text._ZN4llvm3sys2fs9real_pathERKNS_5TwineERNS_15SmallVectorImplIcEEb.part.0.constprop.0+0x115): undefined reference to `__realpath_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Path.cpp.o): in function `std::error_code llvm::sys::fs::remove_directories_impl<llvm::sys::fs::directory_entry>(llvm::sys::fs::directory_entry const&, bool)':
(.text._ZN4llvm3sys2fsL23remove_directories_implINS1_15directory_entryEEESt10error_codeRKT_b+0xca): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Path.cpp.o): in function `std::error_code llvm::sys::fs::remove_directories_impl<llvm::Twine>(llvm::Twine const&, bool)':
(.text._ZN4llvm3sys2fsL23remove_directories_implINS_5TwineEEESt10error_codeRKT_b+0x172): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Process.cpp.o): in function `llvm::sys::Process::GetMallocUsage()':
(.text._ZN4llvm3sys7Process14GetMallocUsageEv+0x16): undefined reference to `mallinfo2'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Process.cpp.o): in function `llvm::sys::Process::StandardOutColumns()':
(.text._ZN4llvm3sys7Process18StandardOutColumnsEv+0x3c): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Process.cpp.o): in function `llvm::sys::Process::StandardErrColumns()':
(.text._ZN4llvm3sys7Process18StandardErrColumnsEv+0x3c): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Process.cpp.o): in function `llvm::sys::Process::GetRandomNumber()':
(.text._ZN4llvm3sys7Process15GetRandomNumberEv+0x1): undefined reference to `arc4random'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Signals.cpp.o): in function `llvm::format_object<int, void*>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJiPvEE7snprintEPcj[_ZNK4llvm13format_objectIJiPvEE7snprintEPcj]+0x26): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Signals.cpp.o): in function `llvm::format_object<unsigned long, unsigned long, unsigned long, char*, unsigned long>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJmmmPcmEE7snprintES1_j[_ZNK4llvm13format_objectIJmmmPcmEE7snprintES1_j]+0x2f): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Signals.cpp.o): in function `llvm::format_object<int, char const*>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJiPKcEE7snprintEPcj[_ZNK4llvm13format_objectIJiPKcEE7snprintEPcj]+0x26): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(Signals.cpp.o): in function `llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) [clone .localalias]':
(.text._ZN4llvm3sys15PrintStackTraceERNS_11raw_ostreamEi+0x38): undefined reference to `backtrace'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDemangle.a(MicrosoftDemangle.cpp.o): in function `llvm::ms_demangle::Demangler::dumpBackReferences() [clone .localalias]':
(.text._ZN4llvm11ms_demangle9Demangler18dumpBackReferencesEv+0x2d): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm11ms_demangle9Demangler18dumpBackReferencesEv+0xa2): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm11ms_demangle9Demangler18dumpBackReferencesEv+0xde): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm11ms_demangle9Demangler18dumpBackReferencesEv+0x10d): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm11ms_demangle9Demangler18dumpBackReferencesEv+0x131): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDemangle.a(MicrosoftDemangle.cpp.o):(.text._ZN4llvm11ms_demangle9Demangler18dumpBackReferencesEv+0x16f): more undefined references to `__printf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPolly.a(ManualOptimizer.cpp.o): in function `(anonymous namespace)::SearchTransformVisitor::visitNode(isl::schedule_node) [clone .part.0] [clone .isra.0]':
(.text._ZN12_GLOBAL__N_122SearchTransformVisitor9visitNodeEN3isl13schedule_nodeE.part.0.isra.0+0xb8): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN12_GLOBAL__N_122SearchTransformVisitor9visitNodeEN3isl13schedule_nodeE.part.0.isra.0+0x19e): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN12_GLOBAL__N_122SearchTransformVisitor9visitNodeEN3isl13schedule_nodeE.part.0.isra.0+0x35c): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN12_GLOBAL__N_122SearchTransformVisitor9visitNodeEN3isl13schedule_nodeE.part.0.isra.0+0x44c): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN12_GLOBAL__N_122SearchTransformVisitor9visitNodeEN3isl13schedule_nodeE.part.0.isra.0+0x605): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPolly.a(ManualOptimizer.cpp.o):(.text._ZN5polly26applyManualTransformationsEPNS_4ScopEN3isl8scheduleERKNS_11DependencesEPN4llvm25OptimizationRemarkEmitterE+0x11e): more undefined references to `__libc_single_threaded' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMOption.a(Option.cpp.o): in function `llvm::opt::Option::acceptInternal(llvm::opt::ArgList const&, llvm::StringRef, unsigned int&) const [clone .localalias]':
(.text._ZNK4llvm3opt6Option14acceptInternalERKNS0_7ArgListENS_9StringRefERj+0x483): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPolly.a(FlattenAlgo.cpp.o): in function `(anonymous namespace)::scheduleExtractDimAff(isl::union_map, unsigned int) [clone .constprop.0]':
(.text._ZN12_GLOBAL__N_121scheduleExtractDimAffEN3isl9union_mapEj.constprop.0+0x88): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN12_GLOBAL__N_121scheduleExtractDimAffEN3isl9union_mapEj.constprop.0+0x12b): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPolly.a(FlattenAlgo.cpp.o): in function `(anonymous namespace)::isDimBoundedByConstant(isl::set, unsigned int) [clone .constprop.0]':
(.text._ZN12_GLOBAL__N_122isDimBoundedByConstantEN3isl3setEj.constprop.0+0x73): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN12_GLOBAL__N_122isDimBoundedByConstantEN3isl3setEj.constprop.0+0x142): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN12_GLOBAL__N_122isDimBoundedByConstantEN3isl3setEj.constprop.0+0x1e5): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPolly.a(FlattenAlgo.cpp.o):(.text._ZN12_GLOBAL__N_118scheduleProjectOutERKN3isl9union_mapEjj+0xc5): more undefined references to `__libc_single_threaded' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ast_build.c.o): in function `isl_ast_build_from_context.localalias':
(.text.isl_ast_build_from_context+0x14f): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_ast_build_from_context+0x184): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ast_build.c.o): in function `isl_ast_build_product':
(.text.isl_ast_build_product+0x31b): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_ast_build_product+0x354): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ctx.c.o): in function `isl_handle_error.part.0':
(.text.isl_handle_error.part.0+0x28): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ctx.c.o): in function `isl_ctx_next_operation':
(.text.isl_ctx_next_operation+0xff): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ctx.c.o): in function `isl_malloc_or_die':
(.text.isl_malloc_or_die+0x155): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ctx.c.o): in function `isl_calloc_or_die':
(.text.isl_calloc_or_die+0x155): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ctx.c.o): in function `isl_realloc_or_die':
(.text.isl_realloc_or_die+0x155): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_ctx.c.o):(.text.isl_handle_error+0x61): more undefined references to `__fprintf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_id.c.o): in function `isl_printer_print_id_list.localalias':
(.text.isl_printer_print_id_list+0xa8): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_id.c.o): in function `isl_printer_print_id':
(.text.isl_printer_print_id+0x57): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_int_sioimath.c.o): in function `isl_sioimath_get_str':
(.text.isl_sioimath_get_str+0x58): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_int_sioimath.c.o): in function `isl_sioimath_read':
(.text.isl_sioimath_read+0xcb): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_int_sioimath.c.o): in function `isl_sioimath_print':
(.text.isl_sioimath_print+0x5c): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_sioimath_print+0x90): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_int_sioimath.c.o): in function `isl_sioimath_dump':
(.text.isl_sioimath_dump+0x61): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_sioimath_dump+0xa5): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_mat.c.o): in function `isl_mat_print_internal.localalias':
(.text.isl_mat_print_internal+0x48): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_mat.c.o):(.text.isl_mat_print_internal+0x115): more undefined references to `__fprintf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_options.c.o): in function `print_version':
(.text.print_version+0x1f): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_output.c.o): in function `print_name':
(.text.print_name+0x6f): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_output.c.o): in function `print_div_list':
(.text.print_div_list+0xd8): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_printer.c.o): in function `file_print_int':
(.text.file_print_int+0x19): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_printer.c.o): in function `file_print_double':
(.text.file_print_double+0x1a): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_printer.c.o): in function `file_end_line':
(.text.file_end_line+0x29): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_printer.c.o): in function `file_start_line':
(.text.file_start_line+0x3d): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_printer.c.o): in function `str_print_double':
(.text.str_print_double+0x35): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.str_print_double+0xb8): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_printer.c.o): in function `str_print_int':
(.text.str_print_int+0x34): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.str_print_int+0xc1): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_printer.c.o): in function `str_print_isl_int':
(.text.str_print_isl_int+0xa0): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_reordering.c.o): in function `isl_reordering_dump':
(.text.isl_reordering_dump+0x4c): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_scheduler_clustering.c.o): in function `cluster_space.isra.0':
(.text.cluster_space.isra.0+0x73): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_scheduler_clustering.c.o): in function `isl_schedule_node_compute_wcc_clustering':
(.text.isl_schedule_node_compute_wcc_clustering+0xc76): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_scheduler_scc.c.o): in function `print_edge':
(.text.print_edge+0x25): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_scheduler_scc.c.o): in function `isl_scc_graph_dump':
(.text.isl_scc_graph_dump+0x56): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_space.c.o): in function `isl_space_set_tuple_name':
(.text.isl_space_set_tuple_name+0x42): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_space.c.o): in function `isl_space_set_dim_name':
(.text.isl_space_set_dim_name+0x47): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_space.c.o): in function `isl_space_lift':
(.text.isl_space_lift+0x25b): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_space_lift+0x373): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_tab.c.o): in function `isl_tab_dump':
(.text.isl_tab_dump+0x4b): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_tab_dump+0x96): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_tab_dump+0x109): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_tab_dump+0x140): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_tab_dump+0x18e): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_tab.c.o):(.text.isl_tab_dump+0x20e): more undefined references to `__fprintf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(gmp_compat.c.o): in function `impq_set_str':
(.text.impq_set_str+0x35): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(imath.c.o): in function `s_kmul':
(.text.s_kmul+0x215): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.s_kmul+0x3d0): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.s_kmul+0x3e4): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.s_kmul+0x644): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.s_kmul+0x658): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(imath.c.o):(.text.s_ksqr.isra.0+0x1fb): more undefined references to `__memset_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_arg.c.o): in function `wrap_msg.constprop.1':
(.text.wrap_msg.constprop.1+0x3b): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.wrap_msg.constprop.1+0xc8): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.wrap_msg.constprop.1+0xe3): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.wrap_msg.constprop.1+0x102): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.wrap_msg.constprop.1+0x13f): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_arg.c.o):(.text.print_default.isra.0+0x37): more undefined references to `__printf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_arg.c.o): in function `print_help':
(.text.print_help+0x3d5): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.print_help+0x450): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.print_help+0x514): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.print_help+0x658): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.print_help+0x6fd): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.print_help+0x825): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_arg.c.o):(.text.print_help+0x875): more undefined references to `__printf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_arg.c.o): in function `parse_option':
(.text.parse_option+0x271): undefined reference to `__isoc23_strtoul'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.parse_option+0x2cd): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.parse_option+0x35b): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.parse_option+0x56f): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.parse_option+0x96b): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.parse_option+0x988): undefined reference to `__isoc23_strtoul'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.parse_option+0x9a0): undefined reference to `__isoc23_strtol'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_arg.c.o): in function `isl_args_parse':
(.text.isl_args_parse+0x5e5): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_args_parse+0x64e): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_args_parse+0x697): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_args_parse+0x6e9): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_args_parse+0x792): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_args_parse+0x7fb): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text.isl_args_parse+0x817): undefined reference to `__printf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_arg.c.o):(.text.isl_args_parse+0x833): more undefined references to `__printf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_dim_map.c.o): in function `isl_dim_map_dump':
(.text.isl_dim_map_dump+0x51): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libPollyISL.a(isl_factorization.c.o): in function `isl_factorizer_dump':
(.text.isl_factorizer_dump+0x66): undefined reference to `__fprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoPDB.a(PDBStringTable.cpp.o): in function `llvm::pdb::PDBStringTable::name_ids() const':
(.text._ZNK4llvm3pdb14PDBStringTable8name_idsEv+0x1b): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoPDB.a(PDBStringTable.cpp.o): in function `llvm::pdb::PDBStringTable::readHashTable(llvm::BinaryStreamReader&) [clone .localalias]':
(.text._ZN4llvm3pdb14PDBStringTable13readHashTableERNS_18BinaryStreamReaderE+0x223): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3pdb14PDBStringTable13readHashTableERNS_18BinaryStreamReaderE+0x2a5): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3pdb14PDBStringTable13readHashTableERNS_18BinaryStreamReaderE+0x351): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm3pdb14PDBStringTable13readHashTableERNS_18BinaryStreamReaderE+0x3ee): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoPDB.a(PDBStringTable.cpp.o):(.text._ZN4llvm3pdb14PDBStringTable13readHashTableERNS_18BinaryStreamReaderE+0x429): more undefined references to `__libc_single_threaded' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoDWARF.a(DWARFGdbIndex.cpp.o): in function `llvm::format_object<unsigned int, unsigned long, unsigned long>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJjmmEE7snprintEPcj[_ZNK4llvm13format_objectIJjmmEE7snprintEPcj]+0x29): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoDWARF.a(DWARFGdbIndex.cpp.o): in function `llvm::format_object<unsigned long, unsigned long, unsigned long, unsigned int>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJmmmjEE7snprintEPcj[_ZNK4llvm13format_objectIJmmmjEE7snprintEPcj]+0x2d): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoDWARF.a(DWARFGdbIndex.cpp.o): in function `llvm::format_object<unsigned int, unsigned int, unsigned int>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJjjjEE7snprintEPcj[_ZNK4llvm13format_objectIJjjjEE7snprintEPcj]+0x2b): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoDWARF.a(DWARFListTable.cpp.o): in function `llvm::format_object<char const*, int, unsigned long>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJPKcimEE7snprintEPcj[_ZNK4llvm13format_objectIJPKcimEE7snprintEPcj]+0x2a): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoDWARF.a(DWARFListTable.cpp.o): in function `llvm::format_object<unsigned short, unsigned char, unsigned char, unsigned int>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJthhjEE7snprintEPcj[_ZNK4llvm13format_objectIJthhjEE7snprintEPcj]+0x32): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoDWARF.a(DWARFListTable.cpp.o):(.text._ZNK4llvm13format_objectIJPKcmS2_EE7snprintEPcj[_ZNK4llvm13format_objectIJPKcmS2_EE7snprintEPcj]+0x29): more undefined references to `__snprintf_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMObject.a(TapiUniversal.cpp.o): in function `llvm::MachO::InterfaceFile::~InterfaceFile()':
(.text._ZN4llvm5MachO13InterfaceFileD2Ev[_ZN4llvm5MachO13InterfaceFileD5Ev]+0x1cc): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMMC.a(MCSectionXCOFF.cpp.o): in function `llvm::format_object<llvm::XCOFF::DwarfSectionSubtypeFlags>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJNS_5XCOFF24DwarfSectionSubtypeFlagsEEE7snprintEPcj[_ZNK4llvm13format_objectIJNS_5XCOFF24DwarfSectionSubtypeFlagsEEE7snprintEPcj]+0x1f): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoCodeView.a(DebugSubsectionRecord.cpp.o): in function `llvm::codeview::DebugSubsectionRecord::DebugSubsectionRecord(llvm::codeview::DebugSubsectionKind, llvm::BinaryStreamRef)':
(.text._ZN4llvm8codeview21DebugSubsectionRecordC2ENS0_19DebugSubsectionKindENS_15BinaryStreamRefE+0x1a): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoCodeView.a(DebugSubsectionRecord.cpp.o): in function `llvm::codeview::DebugSubsectionRecord::getRecordData() const':
(.text._ZNK4llvm8codeview21DebugSubsectionRecord13getRecordDataEv+0x1b): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoCodeView.a(DebugSubsectionRecord.cpp.o): in function `llvm::codeview::DebugSubsectionRecordBuilder::DebugSubsectionRecordBuilder(llvm::codeview::DebugSubsectionRecord const&)':
(.text._ZN4llvm8codeview28DebugSubsectionRecordBuilderC2ERKNS0_21DebugSubsectionRecordE+0x25): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoCodeView.a(DebugSubsectionRecord.cpp.o): in function `llvm::codeview::DebugSubsectionRecord::initialize(llvm::BinaryStreamRef, llvm::codeview::DebugSubsectionRecord&)':
(.text._ZN4llvm8codeview21DebugSubsectionRecord10initializeENS_15BinaryStreamRefERS1_+0x3f): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm8codeview21DebugSubsectionRecord10initializeENS_15BinaryStreamRefERS1_+0xa9): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMDebugInfoCodeView.a(DebugSubsectionRecord.cpp.o):(.text._ZN4llvm8codeview21DebugSubsectionRecord10initializeENS_15BinaryStreamRefERS1_+0x12f): more undefined references to `__libc_single_threaded' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(blake3.c.o): in function `blake3_compress_subtree_wide':
(.text.blake3_compress_subtree_wide+0x670): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(blake3.c.o): in function `llvm_blake3_hasher_update.part.0':
(.text.llvm_blake3_hasher_update.part.0+0xa65): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::initSlowCase(unsigned long, bool) [clone .constprop.0]':
(.text._ZN4llvm5APInt12initSlowCaseEmb.constprop.0+0x2c): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::initSlowCase(unsigned long, bool) [clone .localalias]':
(.text._ZN4llvm5APInt12initSlowCaseEmb+0x36): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::initSlowCase(llvm::APInt const&) [clone .localalias]':
(.text._ZN4llvm5APInt12initSlowCaseERKS0_+0x47): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::initFromArray(llvm::ArrayRef<unsigned long>) [clone .localalias]':
(.text._ZN4llvm5APInt13initFromArrayENS_8ArrayRefImEE+0x85): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm5APInt13initFromArrayENS_8ArrayRefImEE+0xb7): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::APInt(unsigned int, llvm::ArrayRef<unsigned long>)':
(.text._ZN4llvm5APIntC2EjNS_8ArrayRefImEE+0x85): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm5APIntC2EjNS_8ArrayRefImEE+0xb7): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::APInt(unsigned int, unsigned int, unsigned long const*)':
(.text._ZN4llvm5APIntC2EjjPKm+0x85): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm5APIntC2EjjPKm+0xb7): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::sext(unsigned int) const [clone .localalias]':
(.text._ZNK4llvm5APInt4sextEj+0xbe): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::zext(unsigned int) const [clone .localalias]':
(.text._ZNK4llvm5APInt4zextEj+0x76): undefined reference to `__memcpy_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZNK4llvm5APInt4zextEj+0xa5): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o): in function `llvm::APInt::divide(unsigned long const*, unsigned int, unsigned long const*, unsigned int, unsigned long*, unsigned long*) [clone .localalias]':
(.text._ZN4llvm5APInt6divideEPKmjS2_jPmS3_+0x108): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm5APInt6divideEPKmjS2_jPmS3_+0x175): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm5APInt6divideEPKmjS2_jPmS3_+0x1d2): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm5APInt6divideEPKmjS2_jPmS3_+0xaac): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(APInt.cpp.o):(.text._ZN4llvm5APInt10fromStringEjNS_9StringRefEh+0x393): more undefined references to `__memset_chk' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(BinaryStreamRef.cpp.o): in function `llvm::WritableBinaryStreamRef::WritableBinaryStreamRef(llvm::MutableArrayRef<unsigned char>, llvm::endianness)':
(.text._ZN4llvm23WritableBinaryStreamRefC2ENS_15MutableArrayRefIhEENS_10endiannessE+0x78): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(BinaryStreamRef.cpp.o): in function `llvm::BinaryStreamRef::BinaryStreamRef(llvm::ArrayRef<unsigned char>, llvm::endianness)':
(.text._ZN4llvm15BinaryStreamRefC2ENS_8ArrayRefIhEENS_10endiannessE+0x4f): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(BinaryStreamRef.cpp.o): in function `llvm::BinaryStreamRef::BinaryStreamRef(llvm::StringRef, llvm::endianness)':
(.text._ZN4llvm15BinaryStreamRefC2ENS_9StringRefENS_10endiannessE+0x4f): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(BinaryStreamWriter.cpp.o): in function `llvm::BinaryStreamWriter::BinaryStreamWriter(llvm::WritableBinaryStreamRef)':
(.text._ZN4llvm18BinaryStreamWriterC2ENS_23WritableBinaryStreamRefE+0x25): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(BinaryStreamWriter.cpp.o): in function `llvm::BinaryStreamWriter::writeStreamRef(llvm::BinaryStreamRef, unsigned long) [clone .localalias]':
(.text._ZN4llvm18BinaryStreamWriter14writeStreamRefENS_15BinaryStreamRefEm+0x5c): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(BinaryStreamWriter.cpp.o):(.text._ZN4llvm18BinaryStreamWriter14writeStreamRefENS_15BinaryStreamRefEm+0xea): more undefined references to `__libc_single_threaded' follow
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(BranchProbability.cpp.o): in function `llvm::format_object<unsigned int, unsigned int, double>::snprint(char*, unsigned int) const':
(.text._ZNK4llvm13format_objectIJjjdEE7snprintEPcj[_ZNK4llvm13format_objectIJjjdEE7snprintEPcj]+0x2f): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(CachePruning.cpp.o): in function `llvm::pruneCache(llvm::StringRef, llvm::CachePruningPolicy, std::vector<std::unique_ptr<llvm::MemoryBuffer, std::default_delete<llvm::MemoryBuffer> >, std::allocator<std::unique_ptr<llvm::MemoryBuffer, std::default_delete<llvm::MemoryBuffer> > > > const&)':
(.text._ZN4llvm10pruneCacheENS_9StringRefENS_18CachePruningPolicyERKSt6vectorISt10unique_ptrINS_12MemoryBufferESt14default_deleteIS4_EESaIS7_EE+0x60f): undefined reference to `__libc_single_threaded'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(NativeFormatting.cpp.o): in function `llvm::write_double(llvm::raw_ostream&, double, llvm::FloatStyle, std::optional<unsigned long>)':
(.text._ZN4llvm12write_doubleERNS_11raw_ostreamEdNS_10FloatStyleESt8optionalImE+0x19b): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(PrettyStackTrace.cpp.o): in function `llvm::PrettyStackTraceFormat::PrettyStackTraceFormat(char const*, ...)':
(.text._ZN4llvm22PrettyStackTraceFormatC2EPKcz+0x139): undefined reference to `__vsnprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text._ZN4llvm22PrettyStackTraceFormatC2EPKcz+0x1b4): undefined reference to `__vsnprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(SmallPtrSet.cpp.o): in function `llvm::SmallPtrSetImplBase::shrink_and_clear()':
(.text._ZN4llvm19SmallPtrSetImplBase16shrink_and_clearEv+0x96): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(SmallPtrSet.cpp.o): in function `llvm::SmallPtrSetImplBase::Grow(unsigned int) [clone .localalias]':
(.text._ZN4llvm19SmallPtrSetImplBase4GrowEj+0x5b): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(regcomp.c.o): in function `p_bracket':
(.text.p_bracket+0x13e): undefined reference to `__memset_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(regerror.c.o): in function `llvm_regerror':
(.text.llvm_regerror+0x157): undefined reference to `__snprintf_chk'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib/lib/libLLVMSupport.a(regexec.c.o): in function `llvm_regexec':
(.text.llvm_regexec+0x78e): undefined reference to `__memset_chk'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

@andrewrk

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415047
