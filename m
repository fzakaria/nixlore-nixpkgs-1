From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.82.0 -> 0.83.0
Date: Sat, 12 Apr 2025 16:26:53 +0000
Message-ID: <398169.c2798895635@nixpkgs.nixlore.dev>
In-Reply-To: <398169@nixpkgs.nixlore.dev>
References: <398169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398169#issuecomment-2798895635
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/yb93lrj8agnw6l86yz8mbny3xd700ff3-outline-0.83.0.drv' failed with exit code 1;
       last 25 log lines:
       > <--- Last few GCs --->
       >
       > [759:0x30bdde0]    55657 ms: Mark-Compact (reduce) 2033.4 (2083.2) -> 2033.1 (2083.7) MB, 898.39 / 0.00 ms  (average mu = 0.181, current mu = 0.002) allocation failure; scavenge might not succeed
       > [759:0x30bdde0]    56488 ms: Mark-Compact (reduce) 2034.2 (2083.9) -> 2033.8 (2084.7) MB, 827.98 / 0.00 ms  (average mu = 0.101, current mu = 0.004) allocation failure; scavenge might not succeed
       >
       >
       > <--- JS stacktrace --->
       >
       > FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
       > ----- Native stack trace -----
       >
       >  1: 0xaa3323 node::OOMErrorHandler(char const*, v8::OOMDetails const&) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  2: 0xe7b4b0 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  3: 0xe7b8bb v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  4: 0x10b23d7  [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  5: 0x10ca7f9 v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  6: 0x10a2bec v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  7: 0x10a4204 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  8: 0x1082ed7 v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       >  9: 0x14ff230 v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned long*, v8::internal::Isolate*) [/nix/store/0spgg02awhcqn989vyn40w8yjna681gh-nodejs-20.19.0/bin/node]
       > 10: 0x7fffebed9ef6
       > error Command failed with signal "SIGABRT".
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run:
         nix log /nix/store/yb93lrj8agnw6l86yz8mbny3xd700ff3-outline-0.83.0.drv
error: 1 dependencies of derivation '/nix/store/hkh0ypb8pmvzl1xz38wxzfp3fb95gpgd-review-shell.drv' failed to build

```
Phh... guess I need to increase /run further to build this now
