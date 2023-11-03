From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hermit-fb: init at 0-unstable-2024-05-01
Date: Fri, 03 Nov 2023 12:17:00 +0000
Message-ID: <265212.c1792335927@nixpkgs.nixlore.dev>
In-Reply-To: <265212@nixpkgs.nixlore.dev>
References: <265212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265212#issuecomment-1792335927
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doCheck = false` because tests fail like this:

```
hermit-unstable> running 3 tests
hermit-unstable> test has_rdrand_without_detcore ... ok
hermit-unstable> 2023-11-03T11:56:16.702750Z  INFO detcore::scheduler::runqueue: DETLOG SCHEDRAND: seeding scheduler runqueue with seed 0
hermit-unstable> 2023-11-03T11:56:16.702749Z  INFO detcore::scheduler::runqueue: DETLOG SCHEDRAND: seeding scheduler runqueue with seed 0
hermit-unstable> 2023-11-03T11:56:16.703483Z  INFO detcore::tool_local: DETLOG USER RAND: seeding PRNG for root thread with seed 0
hermit-unstable> 2023-11-03T11:56:16.703489Z  INFO detcore::tool_local: DETLOG USER RAND: seeding PRNG for root thread with seed 0
hermit-unstable> 2023-11-03T11:56:16.703492Z  INFO detcore::tool_local: DETLOG CHAOSRAND: seeding chaos scheduler with seed 0
hermit-unstable> 2023-11-03T11:56:16.703497Z  INFO detcore::tool_local: DETLOG CHAOSRAND: seeding chaos scheduler with seed 0
hermit-unstable> 2023-11-03T11:56:16.717579Z  INFO detcore::tool_global: detcore shut down, destroying global state
hermit-unstable> 2023-11-03T11:56:16.717580Z  INFO detcore::tool_global: detcore shut down, destroying global state
hermit-unstable> test getrandom_intercepted ... FAILED
hermit-unstable> test rdrand_rdseed_is_masked ... FAILED
hermit-unstable> failures:
hermit-unstable> ---- getrandom_intercepted stdout ----
hermit-unstable> Expecting determinism:
hermit-unstable> Test Run 1:
hermit-unstable> thread 'getrandom_intercepted' panicked at 'Unsupported processor with feature info: FeatureInfo { extended_family_id: 10, extended_model_id: 2, family_id: 25, model_id: 33, stepping_id: 0, brand_index: 0, cflush_cache_line_size: 8, initial_local_apic_id: 22, max_logical_processor_ids: 32, edx_ecx: SSE3 | PCLMULQDQ | MONITOR | SSSE3 | FMA | CMPXCHG16B | SSE41 | SSE42 | X2APIC | MOVBE | POPCNT | AESNI | XSAVE | OSXSAVE | AVX | F16C | RDRAND | FPU | VME | DE | PSE | TSC | MSR | PAE | MCE | CX8 | APIC | SEP | MTRR | PGE | MCA | CMOV | PAT | PSE36 | CLFSH | MMX | FXSR | SSE | SSE2 | HTT }
hermit-unstable>  Full family_model: (25, 33)', /build/cargo-vendor-dir/reverie-ptrace-0.1.0/src/timer.rs:76:16
hermit-unstable> ---- rdrand_rdseed_is_masked stdout ----
hermit-unstable> Expecting determinism:
hermit-unstable> Test Run 1:
hermit-unstable> thread 'rdrand_rdseed_is_masked' panicked at 'Unsupported processor with feature info: FeatureInfo { extended_family_id: 10, extended_model_id: 2, family_id: 25, model_id: 33, stepping_id: 0, brand_index: 0, cflush_cache_line_size: 8, initial_local_apic_id: 7, max_logical_processor_ids: 32, edx_ecx: SSE3 | PCLMULQDQ | MONITOR | SSSE3 | FMA | CMPXCHG16B | SSE41 | SSE42 | X2APIC | MOVBE | POPCNT | AESNI | XSAVE | OSXSAVE | AVX | F16C | RDRAND | FPU | VME | DE | PSE | TSC | MSR | PAE | MCE | CX8 | APIC | SEP | MTRR | PGE | MCA | CMOV | PAT | PSE36 | CLFSH | MMX | FXSR | SSE | SSE2 | HTT }
hermit-unstable>  Full family_model: (25, 33)', /build/cargo-vendor-dir/reverie-ptrace-0.1.0/src/timer.rs:76:16
hermit-unstable> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
hermit-unstable> failures:
hermit-unstable>     getrandom_intercepted
hermit-unstable>     rdrand_rdseed_is_masked
hermit-unstable> test result: FAILED. 1 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
hermit-unstable> error: test failed, to rerun pass `-p detcore --test tests_misc`
```
