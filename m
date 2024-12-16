From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airdrop-cli: init at 0-unstable-2024-04-13
Date: Mon, 16 Dec 2024 12:20:50 +0000
Message-ID: <355209.c2545484274@nixpkgs.nixlore.dev>
In-Reply-To: <355209@nixpkgs.nixlore.dev>
References: <355209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355209#issuecomment-2545484274
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg complains:
```
/nix/store/bhqyl2380k1nhwxw58ki7k9rdgnks1bd-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:9: error: __bf16 is not supported on this target
typedef __bf16 __v8bf __attribute__((__vector_size__(16), __aligned__(16)));
        ^
Please submit a bug report (https://swift.org/contributing/#reporting-bugs) and include the crash backtrace.
Stack dump:
0.      /nix/store/bhqyl2380k1nhwxw58ki7k9rdgnks1bd-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:76: current parser token ';'
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  .swift-frontend-wrapped  0x0000000105ec92bb llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 59
1  .swift-frontend-wrapped  0x0000000105ec81b7 llvm::sys::RunSignalHandlers() + 279
2  .swift-frontend-wrapped  0x0000000105ec99cb SignalHandler(int) + 363
3  libsystem_platform.dylib 0x00007ff802655c1d _sigtramp + 29
4  libsystem_platform.dylib 0x000070000591b530 _sigtramp + 18446726515936483632
5  .swift-frontend-wrapped  0x0000000104dbe77e processTypeAttrs((anonymous namespace)::TypeProcessingState&, clang::QualType&, TypeAttrLocation, clang::ParsedAttributesView const&) + 5550
6  .swift-frontend-wrapped  0x0000000104db6c17 GetFullTypeForDeclarator((anonymous namespace)::TypeProcessingState&, clang::QualType, clang::TypeSourceInfo*) + 22983
7  .swift-frontend-wrapped  0x0000000104dadf6c clang::Sema::GetTypeForDeclarator(clang::Declarator&, clang::Scope*) + 716
8  .swift-frontend-wrapped  0x000000010474ca46 clang::Sema::HandleDeclarator(clang::Scope*, clang::Declarator&, llvm::MutableArrayRef<clang::TemplateParameterList*>) + 1190
9  .swift-frontend-wrapped  0x000000010474c53a clang::Sema::ActOnDeclarator(clang::Scope*, clang::Declarator&) + 26
10 .swift-frontend-wrapped  0x00000001042ea8b4 clang::Parser::ParseDeclarationAfterDeclaratorAndAttributes(clang::Declarator&, clang::Parser::ParsedTemplateInfo const&, clang::Parser::ForRangeInit*) + 148
11 .swift-frontend-wrapped  0x00000001042e85b2 clang::Parser::ParseDeclGroup(clang::ParsingDeclSpec&, clang::DeclaratorContext, clang::SourceLocation*, clang::Parser::ForRangeInit*) + 882
12 .swift-frontend-wrapped  0x00000001042e1ad6 clang::Parser::ParseSimpleDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, bool, clang::Parser::ForRangeInit*, clang::SourceLocation*) + 758
13 .swift-frontend-wrapped  0x00000001042e1402 clang::Parser::ParseDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, clang::SourceLocation*) + 370
14 .swift-frontend-wrapped  0x00000001043a726b clang::Parser::ParseExternalDeclaration(clang::ParsedAttributes&, clang::ParsingDeclSpec*) + 203
15 .swift-frontend-wrapped  0x00000001043a5855 clang::Parser::ParseTopLevelDecl(clang::OpaquePtr<clang::DeclGroupRef>&, clang::Sema::ModuleImportState&) + 853
16 .swift-frontend-wrapped  0x00000001042cbbde clang::ParseAST(clang::Sema&, bool, bool) + 798
17 .swift-frontend-wrapped  0x00000001040d39a8 clang::FrontendAction::Execute() + 104
18 .swift-frontend-wrapped  0x00000001040487ac clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 860
19 .swift-frontend-wrapped  0x00000001040537d0 void llvm::function_ref<void ()>::callback_fn<compileModuleImpl(clang::CompilerInstance&, clang::SourceLocation, llvm::StringRef, clang::FrontendInputFile, llvm::StringRef, llvm::StringRef, llvm::function_ref<void (clang::CompilerInstance&)>, llvm::function_ref<void (clang::CompilerInstance&)>)::$_7>(long) + 144
20 .swift-frontend-wrapped  0x0000000105e05ab3 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 227
21 .swift-frontend-wrapped  0x0000000105e05bf0 RunSafelyOnThread_Dispatch(void*) + 48
22 .swift-frontend-wrapped  0x0000000105e05d3f void* llvm::thread::ThreadProxy<std::__1::tuple<void (*)(void*), (anonymous namespace)::RunSafelyOnThreadInfo*> >(void*) + 15
23 libsystem_pthread.dylib  0x00007ff80262b259 _pthread_start + 125
24 libsystem_pthread.dylib  0x00007ff802626c7b thread_start + 15
error: builder for '/nix/store/72ycjr2fhd504cyb0jfnpc76pg7igs9g-airdrop-cli-0-unstable-2024-04-13.drv' failed with exit code 1;
```
