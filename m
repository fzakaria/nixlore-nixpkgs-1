From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse: fails to launch on aarch64-darwin
Date: Fri, 13 Jun 2025 12:25:18 +0000
Message-ID: <415690.c2970232196@nixpkgs.nixlore.dev>
In-Reply-To: <415690@nixpkgs.nixlore.dev>
References: <415690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415690#issuecomment-2970232196
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the JIT  feature with `ENABLE_EMBEDDED_COMPILER` stops it from crashing. Worth noting that upstream has this disabled for macOS by default. Disabling this may make certain queries fail out of the box.

The crash itself happens very early on trying to setup up LLVMs debug counter stuff.

Trace
<pre>
`
* thread #1, queue = 'com.apple.main-thread', stop reason = signal SIGABRT
  * frame #0: 0x000000019c469388 libsystem_kernel.dylib`__pthread_kill + 8
    frame #1: 0x000000019c4a288c libsystem_pthread.dylib`pthread_kill + 296
    frame #2: 0x000000019c3abc60 libsystem_c.dylib`abort + 124
    frame #3: 0x0000000112a0817c clickhouse`abort_message + 92
    frame #4: 0x0000000112a0829c clickhouse`demangling_terminate_handler() + 284
    frame #5: 0x0000000112a24eec clickhouse`std::__terminate(void (*)()) + 12
    frame #6: 0x0000000112a24400 clickhouse`__cxxabiv1::failed_throw(__cxxabiv1::__cxa_exception*) + 32
    frame #7: 0x0000000112a243d8 clickhouse`__cxa_throw + 88
    frame #8: 0x0000000105307d6c clickhouse`operator new(unsigned long, std::align_val_t) + 172
    frame #9: 0x000000010f574354 clickhouse`std::__1::pair<llvm::StringMapIterator<llvm::cl::Option*>, bool> llvm::StringMap<llvm::cl::Option*, llvm::MallocAllocator>::try_emplace_with_hash<llvm::cl::Option*>(llvm::StringRef, unsigned int, llvm::cl::Option*&&) + 84
    frame #10: 0x000000010f574514 clickhouse`(anonymous namespace)::CommandLineParser::addOption(llvm::cl::Option*, llvm::cl::SubCommand*) + 180
    frame #11: 0x000000010f563144 clickhouse`llvm::cl::Option::addArgument() + 100
    frame #12: 0x000000010f580390 clickhouse`llvm::cl::list<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, llvm::DebugCounter, llvm::cl::parser<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>::list<char [14], llvm::cl::OptionHidden, llvm::cl::desc, llvm::cl::MiscFlags, llvm::cl::LocationClass<llvm::DebugCounter>>(char const (&) [14], llvm::cl::OptionHidden const&, llvm::cl::desc const&, llvm::cl::MiscFlags const&, llvm::cl::LocationClass<llvm::DebugCounter> const&) + 304
    frame #13: 0x000000010f57f050 clickhouse`(anonymous namespace)::DebugCounterOwner::DebugCounterOwner() + 144
    frame #14: 0x000000010f57ef74 clickhouse`llvm::DebugCounter::instance() + 84
    frame #15: 0x000000010d56bd88 clickhouse`llvm::DebugCounter::registerCounter(llvm::StringRef, llvm::StringRef) + 72
    frame #16: 0x000000010d67ef70 clickhouse`_GLOBAL__sub_I_PassBuilder.cpp + 116
    frame #17: 0x000000019c11eefc dyld`invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 444
    frame #18: 0x000000019c15b640 dyld`invocation function for block in dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 172
    frame #19: 0x000000019c17b58c dyld`invocation function for block in mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 240
    frame #20: 0x000000019c178318 dyld`mach_o::Header::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const + 208
    frame #21: 0x000000019c179a58 dyld`mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 124
    frame #22: 0x000000019c150b60 dyld`dyld3::MachOFile::forEachInitializerPointerSection(Diagnostics&, void (unsigned int, unsigned int, bool&) block_pointer) const + 160
    frame #23: 0x000000019c15b2e0 dyld`dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 432
    frame #24: 0x000000019c11ecb4 dyld`dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 176
    frame #25: 0x000000019c126670 dyld`dyld4::JustInTimeLoader::runInitializers(dyld4::RuntimeState&) const + 36
    frame #26: 0x000000019c11f460 dyld`dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&, dyld3::Array<dyld4::Loader const*>&) const + 308
    frame #27: 0x000000019c123bf0 dyld`dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const::$_0::operator()() const + 180
    frame #28: 0x000000019c11f77c dyld`dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const + 716
    frame #29: 0x000000019c1409e0 dyld`dyld4::APIs::runAllInitializersForMain() + 392
    frame #30: 0x000000019c103e00 dyld`dyld4::prepare(dyld4::APIs&, mach_o::Header const*) + 3092
    frame #31: 0x000000019c1031d8 dyld`dyld4::start(dyld4::KernelArgs*, void*, void*)::$_0::operator()() const + 236
    frame #32: 0x000000019c102b4c dyld`start + 6000
`
</pre>
