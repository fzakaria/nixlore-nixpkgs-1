From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use default llvmPackages for clang
Date: Sun, 25 Feb 2024 09:28:39 +0000
Message-ID: <291312.c1962870314@nixpkgs.nixlore.dev>
In-Reply-To: <291312@nixpkgs.nixlore.dev>
References: <291312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291312#issuecomment-1962870314
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, this isn't going to work. fails on darwin.
```console
/nix/store/nqb0piabsc7hjss366fs2n8jszrclnqd-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:43:9: error: _Float16 is not supported on this target
typedef _Float16 __v8hf __attribute__((__vector_size__(16), __aligned__(16)));
        ^
/nix/store/nqb0piabsc7hjss366fs2n8jszrclnqd-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:44:9: error: _Float16 is not supported on this target
typedef _Float16 __m128h __attribute__((__vector_size__(16), __aligned__(16)));
        ^
/nix/store/nqb0piabsc7hjss366fs2n8jszrclnqd-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:45:9: error: _Float16 is not supported on this target
typedef _Float16 __m128h_u __attribute__((__vector_size__(16), __aligned__(1)));
        ^
/nix/store/nqb0piabsc7hjss366fs2n8jszrclnqd-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:9: error: __bf16 is not supported on this target
typedef __bf16 __v8bf __attribute__((__vector_size__(16), __aligned__(16)));
        ^
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.      Program arguments: /tmp/nix-build-swift-5.8.drv-0/build/llvm/./bin/clang @/private/tmp/nix-build-swift-5.8.drv-0/cc-params.CyUH8R
1.      /nix/store/nqb0piabsc7hjss366fs2n8jszrclnqd-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:76: current parser token ';'
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  clang-15-unwrapped       0x0000000108b21e5c llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 60
1  clang-15-unwrapped       0x0000000108b20c49 llvm::sys::RunSignalHandlers() + 233
2  clang-15-unwrapped       0x0000000108b21372 llvm::sys::CleanupOnSignal(unsigned long) + 258
3  clang-15-unwrapped       0x0000000108a3b6dc CrashRecoverySignalHandler(int) + 204
4  libsystem_platform.dylib 0x00007ff80d187dfd _sigtramp + 29
5  libsystem_platform.dylib 0x0000004100000040 _sigtramp + 18446603649534100064
6  clang-15-unwrapped       0x000000010af73ae7 processTypeAttrs((anonymous namespace)::TypeProcessingState&, clang::QualType&, TypeAttrLocation, clang::ParsedAttributesView const&) + 5735
7  clang-15-unwrapped       0x000000010af6d2d6 GetFullTypeForDeclarator((anonymous namespace)::TypeProcessingState&, clang::QualType, clang::TypeSourceInfo*) + 22966
8  clang-15-unwrapped       0x000000010af6443a clang::Sema::GetTypeForDeclarator(clang::Declarator&, clang::Scope*) + 714
9  clang-15-unwrapped       0x000000010a91d2cc clang::Sema::HandleDeclarator(clang::Scope*, clang::Declarator&, llvm::MutableArrayRef<clang::TemplateParameterList*>) + 1132
10 clang-15-unwrapped       0x000000010a91ce0a clang::Sema::ActOnDeclarator(clang::Scope*, clang::Declarator&) + 26
11 clang-15-unwrapped       0x000000010a64b513 clang::Parser::ParseDeclarationAfterDeclaratorAndAttributes(clang::Declarator&, clang::Parser::ParsedTemplateInfo const&, clang::Parser::ForRangeInit*) + 147
12 clang-15-unwrapped       0x000000010a6489f5 clang::Parser::ParseDeclGroup(clang::ParsingDeclSpec&, clang::DeclaratorContext, clang::SourceLocation*, clang::Parser::ForRangeInit*) + 885
13 clang-15-unwrapped       0x000000010a642149 clang::Parser::ParseSimpleDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, bool, clang::Parser::ForRangeInit*, clang::SourceLocation*) + 761
14 clang-15-unwrapped       0x000000010a641a57 clang::Parser::ParseDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, clang::SourceLocation*) + 375
15 clang-15-unwrapped       0x000000010a705945 clang::Parser::ParseExternalDeclaration(clang::ParsedAttributes&, clang::ParsingDeclSpec*) + 197
16 clang-15-unwrapped       0x000000010a703fc7 clang::Parser::ParseTopLevelDecl(clang::OpaquePtr<clang::DeclGroupRef>&, clang::Sema::ModuleImportState&) + 839
17 clang-15-unwrapped       0x000000010a62c98e clang::ParseAST(clang::Sema&, bool, bool) + 766
18 clang-15-unwrapped       0x000000010959da78 clang::FrontendAction::Execute() + 104
19 clang-15-unwrapped       0x000000010950f1aa clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 858
20 clang-15-unwrapped       0x0000000109620ba3 clang::ExecuteCompilerInvocation(clang::CompilerInstance*) + 723
21 clang-15-unwrapped       0x00000001077a0320 cc1_main(llvm::ArrayRef<char const*>, char const*, void*) + 6912
22 clang-15-unwrapped       0x00000001077911dc ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>&) + 284
23 clang-15-unwrapped       0x00000001093237e7 void llvm::function_ref<void ()>::callback_fn<clang::driver::CC1Command::Execute(llvm::ArrayRef<llvm::Optional<llvm::StringRef> >, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >*, bool*) const::$_0>(long) + 23
24 clang-15-unwrapped       0x0000000108a3b3f5 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 229
25 clang-15-unwrapped       0x0000000109323314 clang::driver::CC1Command::Execute(llvm::ArrayRef<llvm::Optional<llvm::StringRef> >, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >*, bool*) const + 356
26 clang-15-unwrapped       0x00000001092ecff1 clang::driver::Compilation::ExecuteCommand(clang::driver::Command const&, clang::driver::Command const*&) const + 737
27 clang-15-unwrapped       0x00000001092ed3dc clang::driver::Compilation::ExecuteJobs(clang::driver::JobList const&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*> >&) const + 140
28 clang-15-unwrapped       0x000000010930693b clang::driver::Driver::ExecuteCompilation(clang::driver::Compilation&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*> >&) + 427
29 clang-15-unwrapped       0x0000000107790678 main + 9896
30 dyld                     0x00000001150aa52e start + 462
clang-15-unwrapped: error: clang frontend command failed with exit code 136 (use -v to see invocation)
clang version 15.0.0
Target: x86_64-apple-macosx10.13
Thread model: posix
InstalledDir: /tmp/nix-build-swift-5.8.drv-0/build/llvm/./bin
clang-15-unwrapped: warning: overriding '-mmacos-version-min=10.15' option with '-target x86_64-apple-macosx10.13' [-Woverriding-t-option]
clang-15-unwrapped: note: diagnostic msg:
********************

PLEASE ATTACH THE FOLLOWING FILES TO THE BUG REPORT:
Preprocessed source(s) and associated run script(s) are located at:
clang-15-unwrapped: note: diagnostic msg: /private/tmp/nix-build-swift-5.8.drv-0/SwiftNativeNSXXXBaseARC-dc65cf.m
clang-15-unwrapped: note: diagnostic msg: /private/tmp/nix-build-swift-5.8.drv-0/SwiftNativeNSXXXBaseARC-dc65cf.sh
clang-15-unwrapped: note: diagnostic msg: Crash backtrace is located in
clang-15-unwrapped: note: diagnostic msg: /homeless-shelter/Library/Logs/DiagnosticReports/clang-15-unwrapped_<YYYY-MM-DD-HHMMSS>_<hostname>.crash
clang-15-unwrapped: note: diagnostic msg: (choose the .crash file that corresponds to your crash)
clang-15-unwrapped: note: diagnostic msg:

```
