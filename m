From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] swift: source darwin-sdk-setup.bash
Date: Thu, 02 Jan 2025 16:57:29 +0000
Message-ID: <368937.c2568081623@nixpkgs.nixlore.dev>
In-Reply-To: <368937@nixpkgs.nixlore.dev>
References: <368937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368937#issuecomment-2568081623
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode Build failure for `needle` seems to be a regression of this PR:
```
error: 'generator': Invalid manifest (compiled with: ["/nix/store/8106ml5ml07j0157rcxnxx53ppiqw0lj-swift-wrapper-5.8/bin/swiftc", "-vfsoverlay", "/private/tmp/>
error: compile command failed due to signal 8 (use -v to see invocation)
<unknown>:0: warning: overriding '-mmacos-version-min=10.15' option with '-target x86_64-apple-macosx10.15.4'
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/H>
#import <CoreServices/CoreServices.h>
        ^
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework>
#include <emmintrin.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "immintrin.h"
        ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/immintrin.h:31:10: note: in file included from /nix/store/raqax5qp65an4j>
#include <emmintrin.h>
         ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:43:9: error: _Float16 is not supported on this target
typedef _Float16 __v8hf __attribute__((__vector_size__(16), __aligned__(16)));
        ^
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/H>
#import <CoreServices/CoreServices.h>
        ^
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework>
#include <emmintrin.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "immintrin.h"
        ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/immintrin.h:31:10: note: in file included from /nix/store/raqax5qp65an4j>
#include <emmintrin.h>
         ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:44:9: error: _Float16 is not supported on this target
typedef _Float16 __m128h __attribute__((__vector_size__(16), __aligned__(16)));
        ^
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/H>
#import <CoreServices/CoreServices.h>
        ^
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework>
#include <emmintrin.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "immintrin.h"
        ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/immintrin.h:31:10: note: in file included from /nix/store/raqax5qp65an4j>
#include <emmintrin.h>
         ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:45:9: error: _Float16 is not supported on this target
typedef _Float16 __m128h_u __attribute__((__vector_size__(16), __aligned__(1)));
        ^
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/H>
#import <CoreServices/CoreServices.h>
        ^
/nix/store/kdhym32zyhxb76g4a9cl7qh35cyljb96-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework>
#include <emmintrin.h>
         ^
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "immintrin.h"
        ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/immintrin.h:31:10: note: in file included from /nix/store/raqax5qp65an4j>
#include <emmintrin.h>
         ^
/nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:9: error: __bf16 is not supported on this target
typedef __bf16 __v8bf __attribute__((__vector_size__(16), __aligned__(16)));
        ^
Please submit a bug report (https://swift.org/contributing/#reporting-bugs) and include the crash backtrace.
Stack dump:
0.      /nix/store/raqax5qp65an4jcwj1bzd5lq589ywpg0-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:76: current parser token ';'
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  .swift-frontend-wrapped  0x00000001091f52bb llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 59
1  .swift-frontend-wrapped  0x00000001091f41b7 llvm::sys::RunSignalHandlers() + 279
2  .swift-frontend-wrapped  0x00000001091f59cb SignalHandler(int) + 363
3  libsystem_platform.dylib 0x00007ff801452e1d _sigtramp + 29
4  libsystem_platform.dylib 0x0000000000000001 _sigtramp + 18446603370559623681
5  .swift-frontend-wrapped  0x00000001080ea77e processTypeAttrs((anonymous namespace)::TypeProcessingState&, clang::QualType&, TypeAttrLocation, clang::ParsedA>
6  .swift-frontend-wrapped  0x00000001080e2c17 GetFullTypeForDeclarator((anonymous namespace)::TypeProcessingState&, clang::QualType, clang::TypeSourceInfo*) +>
7  .swift-frontend-wrapped  0x00000001080d9f6c clang::Sema::GetTypeForDeclarator(clang::Declarator&, clang::Scope*) + 716
8  .swift-frontend-wrapped  0x0000000107a78a46 clang::Sema::HandleDeclarator(clang::Scope*, clang::Declarator&, llvm::MutableArrayRef<clang::TemplateParameterL>
9  .swift-frontend-wrapped  0x0000000107a7853a clang::Sema::ActOnDeclarator(clang::Scope*, clang::Declarator&) + 26
10 .swift-frontend-wrapped  0x00000001076168b4 clang::Parser::ParseDeclarationAfterDeclaratorAndAttributes(clang::Declarator&, clang::Parser::ParsedTemplateInf>
11 .swift-frontend-wrapped  0x00000001076145b2 clang::Parser::ParseDeclGroup(clang::ParsingDeclSpec&, clang::DeclaratorContext, clang::SourceLocation*, clang::>
12 .swift-frontend-wrapped  0x000000010760dad6 clang::Parser::ParseSimpleDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&>
13 .swift-frontend-wrapped  0x000000010760d402 clang::Parser::ParseDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, clan>
14 .swift-frontend-wrapped  0x00000001076d326b clang::Parser::ParseExternalDeclaration(clang::ParsedAttributes&, clang::ParsingDeclSpec*) + 203
15 .swift-frontend-wrapped  0x00000001076d1855 clang::Parser::ParseTopLevelDecl(clang::OpaquePtr<clang::DeclGroupRef>&, clang::Sema::ModuleImportState&) + 853
16 .swift-frontend-wrapped  0x00000001075f7bde clang::ParseAST(clang::Sema&, bool, bool) + 798
17 .swift-frontend-wrapped  0x00000001073ff9a8 clang::FrontendAction::Execute() + 104
18 .swift-frontend-wrapped  0x00000001073747ac clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 860
19 .swift-frontend-wrapped  0x000000010737f7d0 void llvm::function_ref<void ()>::callback_fn<compileModuleImpl(clang::CompilerInstance&, clang::SourceLocation,>
20 .swift-frontend-wrapped  0x0000000109131ab3 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 227
21 .swift-frontend-wrapped  0x0000000109131bf0 RunSafelyOnThread_Dispatch(void*) + 48
22 .swift-frontend-wrapped  0x0000000109131d3f void* llvm::thread::ThreadProxy<std::__1::tuple<void (*)(void*), (anonymous namespace)::RunSafelyOnThreadInfo*> >
23 libsystem_pthread.dylib  0x00007ff80141c253 _pthread_start + 99
24 libsystem_pthread.dylib  0x00007ff801417bef thread_start + 15
```
