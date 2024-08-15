From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_9: 9.7.0 -> 9.9.0
Date: Thu, 15 Aug 2024 09:19:50 +0000
Message-ID: <334716.c2290953329@nixpkgs.nixlore.dev>
In-Reply-To: <334716@nixpkgs.nixlore.dev>
References: <334716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334716#issuecomment-2290953329
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitbutler`, `pot` and `surrealist` fail on master too.

However `vikunja` builds on master but runs out of memory on this PR:
```
vikunja-frontend> <--- Last few GCs --->
vikunja-frontend> 
vikunja-frontend> [1695:0x3079980]   238846 ms: Mark-Compact (reduce) 1810.0 (1850.4) -> 1809.6 (1850.9) MB, 1496.75 / 0.00 ms  (average mu = 0.157, current mu = 0.006) allocation failure; scavenge might not succeed
vikunja-frontend> [1695:0x3079980]   240443 ms: Mark-Compact (reduce) 1810.6 (1850.9) -> 1810.3 (1851.6) MB, 1589.82 / 0.00 ms  (average mu = 0.083, current mu = 0.004) allocation failure; scavenge might not succeed
vikunja-frontend> 
vikunja-frontend> 
vikunja-frontend> <--- JS stacktrace --->
vikunja-frontend> 
vikunja-frontend> FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
vikunja-frontend> ----- Native stack trace -----
vikunja-frontend> 
vikunja-frontend>  1: 0xaaae51 node::OOMErrorHandler(char const*, v8::OOMDetails const&) [node]
vikunja-frontend>  2: 0xe30f50 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [node]
vikunja-frontend>  3: 0xe31334 v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [node]
vikunja-frontend>  4: 0x1060b57  [node]
vikunja-frontend>  5: 0x10796c9 v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [node]
vikunja-frontend>  6: 0x1052337 v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [node]
vikunja-frontend>  7: 0x1052f74 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [node]
vikunja-frontend>  8: 0x103229e v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) [node]
vikunja-frontend>  9: 0x149bfc0 v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned long*, v8::internal::Isolate*) [node]
vikunja-frontend> 10: 0x18ddef6  [node]
vikunja-frontend>  ELIFECYCLE  Command failed with exit code 134.
```
@ofborg build vikunja
