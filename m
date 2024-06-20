From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Thu, 20 Jun 2024 08:41:06 +0000
Message-ID: <320597.c2180138354@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2180138354
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM (don't have a fix for this one...)

```
llvm> Failed Tests (19):
llvm>   LLVM :: ExecutionEngine/OrcLazy/anonymous_globals.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/basic-object-file-loading.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/basic-whole-module-partitions.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/common-symbols.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/emulated-tls.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/global-ctors-and-dtors.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/global_aliases.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/hidden-visibility.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/minimal.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/module-flags.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/multiple-compile-threads-basic.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/printargv.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/private_linkage.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/single-function-call.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/static-initializers-in-objectfiles.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/static-library-support.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/weak-function.ll
llvm>   LLVM :: ExecutionEngine/OrcLazy/weak-non-materialization.ll
llvm>   LLVM-Unit :: ExecutionEngine/Orc/./OrcJITTests/58/75
llvm> Testing Time: 121.32s
llvm>   Skipped          :    15
llvm>   Unsupported      :  1797
llvm>   Passed           : 54016
llvm>   Expectedly Failed:   174
llvm>   Failed           :    19
llvm> FAILED: CMakeFiles/check-all /build/llvm-src-17.0.6/llvm/build/CMakeFiles/check-all
llvm> cd /build/llvm-src-17.0.6/llvm/build && /nix/store/0j1101rd67wnxn1v2bm6prbydmi2zfl1-python3-3.11.9-env/bin/python3.11 /build/llvm-src-17.0.6/llvm/build/./bin/llvm-lit -svj48 --no-progress-bar --param polly_site_config=/build/llvm-src-17.0.6/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/build/llvm-src-17.0.6/llvm/build/tools/polly/test/Unit/lit.site.cfg /build/llvm-src-17.0.6/llvm/build/tools/polly/test /build/llvm-src-17.0.6/llvm/build/utils/lit /build/llvm-src-17.0.6/llvm/build/test
```
