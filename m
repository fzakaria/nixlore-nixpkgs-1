From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: LLVM on ppc64le, dsymutil test failure
Date: Tue, 01 Apr 2025 12:57:39 +0000
Message-ID: <395168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395168
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

Building LLVM results in a check failure

` nix --extra-experimental-features nix-command --extra-experimental-features flakes build .#llvm
`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: -j32 check-all
[1/2] Preparing lit tests
[1/2] Running all regression tests
llvm-lit: /build/llvm-src-18.1.8/llvm/utils/lit/lit/llvm/config.py:502: note: using split-file: /build/llvm-src-18.1.8/llvm/build/bin/split-file
llvm-lit: /build/llvm-src-18.1.8/llvm/utils/lit/lit/llvm/config.py:502: note: using yaml2obj: /build/llvm-src-18.1.8/llvm/build/bin/yaml2obj
llvm-lit: /build/llvm-src-18.1.8/llvm/utils/lit/lit/llvm/config.py:502: note: using llvm-objcopy: /build/llvm-src-18.1.8/llvm/build/bin/llvm-objcopy
-- Testing: 53395 tests, 32 workers --
FAIL: LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-predictable-output2.test (46419 of 53395)
******************** TEST 'LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-predictable-output2.test' FAILED ********************
Exit Code: 139

Command Output (stderr):
--
RUN: at line 1: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerPar>
+ /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/o>
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/foo1.o: timestamp mismatch between object file (1970-01-01 00>
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/foo2.o: timestamp mismatch between object file (1970-01-01 00>
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/foo3.o: timestamp mismatch between object file (1970-01-01 00>
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/main.o: timestamp mismatch between object file (1970-01-01 00>
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
/build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-predictable-output2.test.script: line 8: 254945 Segmentation fault    >

--

********************
FAIL: LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-string.test (46423 of 53395)
******************** TEST 'LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-string.test' FAILED ********************
Exit Code: 2

Command Output (stderr):
--
RUN: at line 1: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f -o - -oso-prepend-path=/build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/>
+ /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f -o - -oso-prepend-path=/build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerPar>
+ /build/llvm-src-18.1.8/llvm/build/bin/llvm-dwarfdump --verify -
+ /build/llvm-src-18.1.8/llvm/build/bin/FileCheck -check-prefixes=VERIFY /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/odr-string.test
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/foo1.o: timestamp mismatch between object file (1970-01-01 00>
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/foo2.o: timestamp mismatch between object file (1970-01-01 00>
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/foo3.o: timestamp mismatch between object file (1970-01-01 00>
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../Inputs/String/main.o: timestamp mismatch between object file (1970-01-01 00>
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
error: -: The file was not recognized as a valid object file
FileCheck error: '<stdin>' is empty.
FileCheck command line:  /build/llvm-src-18.1.8/llvm/build/bin/FileCheck -check-prefixes=VERIFY /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinker>

--

********************
FAIL: LLVM :: tools/dsymutil/X86/op-convert.test (46424 of 53395)
******************** TEST 'LLVM :: tools/dsymutil/X86/op-convert.test' FAILED ********************
Exit Code: 2

Command Output (stderr):
--
RUN: at line 1: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp --ver>
+ /build/llvm-src-18.1.8/llvm/build/bin/dsymutil -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp --verify -oso-prepe>
RUN: at line 2: /build/llvm-src-18.1.8/llvm/build/bin/llvm-dwarfdump /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp | /bu>
+ /build/llvm-src-18.1.8/llvm/build/bin/llvm-dwarfdump /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp
+ /build/llvm-src-18.1.8/llvm/build/bin/FileCheck /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/op-convert.test
RUN: at line 4: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker parallel -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-conv>
+ /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker parallel -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp ->
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
Stack dump:
0.      Program arguments: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker parallel -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Out>
 #0 0x00007fffeeda13dc llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xfa13dc)
 #1 0x00007fffeed9ef6c llvm::sys::CleanupOnSignal(unsigned long) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xf9ef6c)
 #2 0x00007fffeec4ba98 CrashRecoverySignalHandler(int) CrashRecoveryContext.cpp:0:0
 #3 0x00007ffff7f70454 (linux-vdso64.so.1+0x454)
 #4 0x00007ffff0043fb8 llvm::dwarf_linker::parallel::TypeUnit::finalizeTypeEntryRec(unsigned long, llvm::DIE*, llvm::StringMapEntry<std::atomic<llvm::dwarf_lin>
 #5 0x00007ffff00474bc llvm::dwarf_linker::parallel::TypeUnit::createDIETree(llvm::BumpPtrAllocatorImpl<llvm::MallocAllocator, 4096ul, 4096ul, 128ul>&)::'lambd>
 #6 0x00007fffeecaea20 llvm::parallel::TaskGroup::spawn(std::function<void ()>, bool) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xeaea20)
 #7 0x00007ffff0049ef8 llvm::dwarf_linker::parallel::TypeUnit::finishCloningAndEmit(llvm::Triple const&) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1>
 #8 0x00007ffff00649a4 llvm::dwarf_linker::parallel::DWARFLinkerImpl::link() (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0x22649a4)
 #9 0x0000000010047dd8 bool llvm::dsymutil::DwarfLinkerForBinary::linkImpl<llvm::dwarf_linker::parallel::DWARFLinker>(llvm::dsymutil::DebugMap const&, llvm::dw>
#10 0x000000001004a854 llvm::dsymutil::DwarfLinkerForBinary::link(llvm::dsymutil::DebugMap const&) (/build/llvm-src-18.1.8/llvm/build/bin/dsymutil+0x1004a854)
#11 0x0000000010011cb8 dsymutil_main(int, char**, llvm::ToolContext const&)::'lambda'()::operator()() const::'lambda'(std::shared_ptr<llvm::raw_fd_ostream>)::o>
#12 0x0000000010019c5c dsymutil_main(int, char**, llvm::ToolContext const&)::'lambda'()::operator()() const dsymutil.cpp:0:0
#13 0x00007fffeec4c308 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xe4c308)
#14 0x000000001001dcc0 dsymutil_main(int, char**, llvm::ToolContext const&) (/build/llvm-src-18.1.8/llvm/build/bin/dsymutil+0x1001dcc0)
#15 0x000000001000e764 main (/build/llvm-src-18.1.8/llvm/build/bin/dsymutil+0x1000e764)
#16 0x00007fffed62b42c __libc_start_call_main (/nix/store/2082kif646zb500z5qkjszkpgn3ldvbb-glibc-2.40-66/lib/libc.so.6+0x2b42c)
#17 0x00007fffed62b66c __libc_start_main@GLIBC_2.17 (/nix/store/2082kif646zb500z5qkjszkpgn3ldvbb-glibc-2.40-66/lib/libc.so.6+0x2b66c)
********************
Reproducer written to /build/lit-tmp-o_f63thl/dsymutil-8fc0a0
Please include the reproducer and the following invocation in your bug report:
/build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker parallel -f -o /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp --v>
********************
RUN: at line 5: /build/llvm-src-18.1.8/llvm/build/bin/llvm-dwarfdump /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp | /bu>
+ /build/llvm-src-18.1.8/llvm/build/bin/llvm-dwarfdump /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp
+ /build/llvm-src-18.1.8/llvm/build/bin/FileCheck /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/op-convert.test
error: /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/Output/op-convert.test.tmp: The file was not recognized as a valid object file
FileCheck error: '<stdin>' is empty.
FileCheck command line:  /build/llvm-src-18.1.8/llvm/build/bin/FileCheck /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/op-convert.test

--

********************
FAIL: LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-parents.test (46467 of 53395)
******************** TEST 'LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-parents.test' FAILED ********************
Exit Code: 2

Command Output (stderr):
--
RUN: at line 1: /build/llvm-src-18.1.8/llvm/build/bin/yaml2obj /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/odr-parents.test -o /bui>
+ /build/llvm-src-18.1.8/llvm/build/bin/yaml2obj /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/odr-parents.test -o /build/llvm-src-18>
RUN: at line 2: echo '---' > /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-parents.test.tmp2.map
+ echo ---
RUN: at line 3: echo "triple:          'x86_64-apple-darwin'" >> /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-paren>
+ echo 'triple:          '\''x86_64-apple-darwin'\'''
RUN: at line 4: echo 'objects:'  >> /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-parents.test.tmp2.map
+ echo objects:
RUN: at line 5: echo " -  filename: '/build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-parents.test.tmp.o'" >> /build/ll>
+ echo ' -  filename: '\''/build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-parents.test.tmp.o'\'''
RUN: at line 6: echo '    symbols:' >> /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-parents.test.tmp2.map
+ echo '    symbols:'
RUN: at line 7: echo '      - { sym: __Z3foov, objAddr: 0x0, binAddr: 0x10000, size: 0x10 }' >> /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARF>
+ echo '      - { sym: __Z3foov, objAddr: 0x0, binAddr: 0x10000, size: 0x10 }'
RUN: at line 8: echo '...' >> /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-parents.test.tmp2.map
+ echo ...
RUN: at line 9: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -y /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParall>
+ /build/llvm-src-18.1.8/llvm/build/bin/FileCheck /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/odr-parents.test
+ /build/llvm-src-18.1.8/llvm/build/bin/llvm-dwarfdump -a -
+ /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -y /build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr->
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
 #0 0x00007fffeeda13dc llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xfa13dc)
 #1 0x00007fffeed9e090 SignalHandler(int) Signals.cpp:0:0
 #2 0x00007ffff7f70454 (linux-vdso64.so.1+0x454)
 #3 0x00007ffff003672c llvm::dwarf_linker::parallel::CompileUnit::createTypeDIEandCloneAttributes(llvm::DWARFDebugInfoEntry const*, llvm::dwarf_linker::paralle>
 #4 0x00007ffff0036c40 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #5 0x00007ffff0036ce8 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #6 0x00007ffff0041180 llvm::dwarf_linker::parallel::CompileUnit::cloneAndEmit(std::optional<std::reference_wrapper<llvm::Triple const>>, llvm::dwarf_linker::p>
 #7 0x00007ffff0062c1c llvm::dwarf_linker::parallel::DWARFLinkerImpl::LinkContext::linkSingleCompileUnit(llvm::dwarf_linker::parallel::CompileUnit&, llvm::dwar>
 #8 0x00007fffeecaeb44 llvm::parallelFor(unsigned long, unsigned long, llvm::function_ref<void (unsigned long)>) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM>
 #9 0x00007ffff005f67c llvm::dwarf_linker::parallel::DWARFLinkerImpl::LinkContext::link(llvm::dwarf_linker::parallel::TypeUnit*) (/build/llvm-src-18.1.8/llvm/b>
#10 0x00007ffff0061ed4 std::_Function_handler<void (), llvm::dwarf_linker::parallel::DWARFLinkerImpl::link()::'lambda0'()>::_M_invoke(std::_Any_data const&) DW>
#11 0x00007fffeec03d18 std::_Function_handler<void (), llvm::ThreadPool::createTaskAndFuture(std::function<void ()>)::'lambda'()>::_M_invoke(std::_Any_data con>
#12 0x00007fffeed01c44 llvm::ThreadPool::processTasks(llvm::ThreadPoolTaskGroup*) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xf01c44)
#13 0x00007fffeed02864 void* llvm::thread::ThreadProxy<std::tuple<llvm::ThreadPool::grow(int)::'lambda'()>>(void*) ThreadPool.cpp:0:0
#14 0x00007fffed6b54e0 start_thread (/nix/store/2082kif646zb500z5qkjszkpgn3ldvbb-glibc-2.40-66/lib/libc.so.6+0xb54e0)
error: -: The file was not recognized as a valid object file
FileCheck error: '<stdin>' is empty.
FileCheck command line:  /build/llvm-src-18.1.8/llvm/build/bin/FileCheck /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/odr-parents.te>

--

********************
FAIL: LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-member-functions.cpp (46474 of 53395)
******************** TEST 'LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-member-functions.cpp' FAILED ********************
Exit Code: 139

Command Output (stderr):
--
RUN: at line 7: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f  -oso-prepend-path=/build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWAR>
+ /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f -oso-prepend-path=/build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel>
warning: Unable to open /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-member-functions/4.o No such file or directory
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-member-functions/4.o: No such file or directory
note: while processing /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-member-functions/4.o
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
 #0 0x00007fffeeda13dc llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xfa13dc)
 #1 0x00007fffeed9e090 SignalHandler(int) Signals.cpp:0:0
 #2 0x00007ffff7f70454 (linux-vdso64.so.1+0x454)
 #3 0x00007ffff0032c4c llvm::dwarf_linker::parallel::CompileUnit::allocateTypeDie(llvm::dwarf_linker::parallel::TypeEntryBody*, llvm::dwarf_linker::parallel::D>
 #4 0x00007ffff00362e8 llvm::dwarf_linker::parallel::CompileUnit::createTypeDIEandCloneAttributes(llvm::DWARFDebugInfoEntry const*, llvm::dwarf_linker::paralle>
 #5 0x00007ffff0036c40 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #6 0x00007ffff0036ce8 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #7 0x00007ffff0036ce8 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #8 0x00007ffff0041180 llvm::dwarf_linker::parallel::CompileUnit::cloneAndEmit(std::optional<std::reference_wrapper<llvm::Triple const>>, llvm::dwarf_linker::p>
 #9 0x00007ffff0062c1c llvm::dwarf_linker::parallel::DWARFLinkerImpl::LinkContext::linkSingleCompileUnit(llvm::dwarf_linker::parallel::CompileUnit&, llvm::dwar>
#10 0x00007fffeecaabdc std::_Function_handler<void (), llvm::parallelFor(unsigned long, unsigned long, llvm::function_ref<void (unsigned long)>)::'lambda0'()>:>
#11 0x00007fffeecab1a0 std::_Function_handler<void (), llvm::parallel::TaskGroup::spawn(std::function<void ()>, bool)::'lambda'()>::_M_invoke(std::_Any_data co>
#12 0x00007fffeecabd58 std::thread::_State_impl<std::thread::_Invoker<std::tuple<llvm::parallel::detail::(anonymous namespace)::ThreadPoolExecutor::ThreadPoolE>
#13 0x00007fffedb58570 execute_native_thread_routine (/nix/store/1ln5mixs9bqyya2kxfw4vrfys2yl2fk2-gcc-13.3.0-lib/lib/libstdc++.so.6+0x158570)
#14 0x00007fffed6b54e0 start_thread (/nix/store/2082kif646zb500z5qkjszkpgn3ldvbb-glibc-2.40-66/lib/libc.so.6+0xb54e0)
/build/llvm-src-18.1.8/llvm/build/test/tools/dsymutil/X86/DWARFLinkerParallel/Output/odr-member-functions.cpp.script: line 2: 254440 Segmentation fault      (c>

--

********************
FAIL: LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-uniquing.cpp (46475 of 53395)
******************** TEST 'LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-uniquing.cpp' FAILED ********************
Exit Code: 2

Command Output (stderr):
--
RUN: at line 15: /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f -oso-prepend-path=/build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWAR>
+ /build/llvm-src-18.1.8/llvm/build/bin/dsymutil --linker=parallel -f -oso-prepend-path=/build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel>
+ /build/llvm-src-18.1.8/llvm/build/bin/llvm-dwarfdump --verify -
+ /build/llvm-src-18.1.8/llvm/build/bin/FileCheck -check-prefixes=VERIFY /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/odr-uniquing.c>
warning: Unable to open /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-uniquing/3.o No such file or directory
warning: Unable to open /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-uniquing/4.o No such file or directory
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-uniquing/3.o: No such file or directory
note: while processing /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-uniquing/3.o
warning: /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-uniquing/4.o: No such file or directory
note: while processing /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinkerParallel/../../Inputs/odr-uniquing/4.o
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
 #0 0x00007fffeeda13dc llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/build/llvm-src-18.1.8/llvm/build/lib/libLLVM.so.18.1+0xfa13dc)
 #1 0x00007fffeed9e090 SignalHandler(int) Signals.cpp:0:0
 #2 0x00007ffff7f70454 (linux-vdso64.so.1+0x454)
 #3 0x00007ffff0032c4c llvm::dwarf_linker::parallel::CompileUnit::allocateTypeDie(llvm::dwarf_linker::parallel::TypeEntryBody*, llvm::dwarf_linker::parallel::D>
 #4 0x00007ffff00362e8 llvm::dwarf_linker::parallel::CompileUnit::createTypeDIEandCloneAttributes(llvm::DWARFDebugInfoEntry const*, llvm::dwarf_linker::paralle>
 #5 0x00007ffff0036c40 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #6 0x00007ffff0036ce8 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #7 0x00007ffff0036ce8 llvm::dwarf_linker::parallel::CompileUnit::cloneDIE(llvm::DWARFDebugInfoEntry const*, llvm::StringMapEntry<std::atomic<llvm::dwarf_linke>
 #8 0x00007ffff0041180 llvm::dwarf_linker::parallel::CompileUnit::cloneAndEmit(std::optional<std::reference_wrapper<llvm::Triple const>>, llvm::dwarf_linker::p>
 #9 0x00007ffff0062c1c llvm::dwarf_linker::parallel::DWARFLinkerImpl::LinkContext::linkSingleCompileUnit(llvm::dwarf_linker::parallel::CompileUnit&, llvm::dwar>
#10 0x00007fffeecaabdc std::_Function_handler<void (), llvm::parallelFor(unsigned long, unsigned long, llvm::function_ref<void (unsigned long)>)::'lambda0'()>:>
#11 0x00007fffeecab1a0 std::_Function_handler<void (), llvm::parallel::TaskGroup::spawn(std::function<void ()>, bool)::'lambda'()>::_M_invoke(std::_Any_data co>
#12 0x00007fffeecabd58 std::thread::_State_impl<std::thread::_Invoker<std::tuple<llvm::parallel::detail::(anonymous namespace)::ThreadPoolExecutor::ThreadPoolE>
#13 0x00007fffedb58570 execute_native_thread_routine (/nix/store/1ln5mixs9bqyya2kxfw4vrfys2yl2fk2-gcc-13.3.0-lib/lib/libstdc++.so.6+0x158570)
#14 0x00007fffed6b54e0 start_thread (/nix/store/2082kif646zb500z5qkjszkpgn3ldvbb-glibc-2.40-66/lib/libc.so.6+0xb54e0)
error: -: The file was not recognized as a valid object file
FileCheck error: '<stdin>' is empty.
FileCheck command line:  /build/llvm-src-18.1.8/llvm/build/bin/FileCheck -check-prefixes=VERIFY /build/llvm-src-18.1.8/llvm/test/tools/dsymutil/X86/DWARFLinker>

--

********************
********************
Failed Tests (6):
  LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-member-functions.cpp
  LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-parents.test
  LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-predictable-output2.test
  LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-string.test
  LLVM :: tools/dsymutil/X86/DWARFLinkerParallel/odr-uniquing.cpp
  LLVM :: tools/dsymutil/X86/op-convert.test


Testing Time: 261.75s

Total Discovered Tests: 59261
  Skipped          :    64 (0.11%)
  Unsupported      :  2023 (3.41%)
  Passed           : 56989 (96.17%)
  Expectedly Failed:   179 (0.30%)
  Failed           :     6 (0.01%)
FAILED: CMakeFiles/check-all /build/llvm-src-18.1.8/llvm/build/CMakeFiles/check-all 
cd /build/llvm-src-18.1.8/llvm/build && /nix/store/y1v4q6k83pr9zbdv3cg0j0xw3l63qc3a-python3-3.12.8-env/bin/python3.12 /build/llvm-src-18.1.8/llvm/build/./bin/l>
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata
```$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"powerpc64le-linux"`
 - host os: `Linux 6.1.0-32-powerpc64le, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixpkgs"`
 - channels(<username>): `"nixpkgs"`
 - nixpkgs: `/home/<username>/.nix-defexpr/channels/nixpkgs`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395168
