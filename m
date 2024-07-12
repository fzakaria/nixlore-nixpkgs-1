From: "huwaireb" <huwaireb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Fri, 12 Jul 2024 16:53:23 +0000
Message-ID: <320900.c2225962242@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2225962242
X-GitHub-Login: huwaireb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #326588 seems to fix it even without #307880 (see nixpkgs-review).

It builds sure, but try using it. You should run into similar issues as above

> On my machine `swiftc` itself has built successfully, but whenever I try to use it, I get following on the Console:
>
> ```
> <many sandbox violations skipped>
> 0	error	22:21:30.398565+0200	kernel	Sandbox: .swift-frontend-wrapped(15482) deny(1) file-read-metadata /usr/libexec/swift
> 0	error	22:21:30.398576+0200	kernel	Sandbox: .swift-frontend-wrapped(15482) deny(1) file-read-metadata /usr/bin
> 0	default	22:21:30.411803+0200	kernel	CODE SIGNING: cs_invalid_page(0x108934000): p=15482[.swift-frontend-] final status 0x23000200, denying page sending SIGKILL
> 0	default	22:21:30.411813+0200	kernel	CODE SIGNING: process 15482[.swift-frontend-]: rejecting invalid page at address 0x108934000 from offset 0x4748000 in file "/nix/store/740l3753ba41sn99gr2npdjmbqylbikm-swift-5.8/bin/.swift-frontend-wrapped" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
> ```
>
> and then the following crash report is generated:
>
> Report
> The stacktrace:
>
> ```
> Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
> 0   .swift-frontend-wrapped       	       0x10837df6c llvm::StringMapImpl::LookupBucketFor(llvm::StringRef) + 96
> 1   .swift-frontend-wrapped       	       0x10831f788 std::__1::pair<llvm::StringMapIterator<llvm::cl::Option*>, bool> llvm::StringMap<llvm::cl::Option*, llvm::MallocAllocator>::try_emplace<llvm::cl::Option*>(llvm::StringRef, llvm::cl::Option*&&) + 44
> 2   .swift-frontend-wrapped       	       0x10831fa1c (anonymous namespace)::CommandLineParser::addOption(llvm::cl::Option*, llvm::cl::SubCommand*) + 140
> 3   .swift-frontend-wrapped       	       0x108314268 llvm::cl::Option::addArgument() + 80
> 4   .swift-frontend-wrapped       	       0x104befb10 _GLOBAL__sub_I_LSLocationPrinter.cpp + 996
> ```
>
> suggests that the issue happens during library initialisation, probably at first memory allocation.
>
> Also note that the code that triggers this was removed in Swift 5.10 with [swiftlang/swift#67395](https://github.com/swiftlang/swift/pull/67395)
