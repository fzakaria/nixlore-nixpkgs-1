From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Tue, 05 Nov 2024 04:41:10 +0000
Message-ID: <351868.c2456219899@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2456219899
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
arrow-cpp> [----------] 1 test from DefaultMemoryPool
arrow-cpp> [ RUN      ] DefaultMemoryPool.Identity
arrow-cpp> [       OK ] DefaultMemoryPool.Identity (0 ms)
arrow-cpp> [----------] 1 test from DefaultMemoryPool (0 ms total)
arrow-cpp>
arrow-cpp> [----------] 1 test from LoggingMemoryPool
arrow-cpp> [ RUN      ] LoggingMemoryPool.Logging
arrow-cpp> Allocate: size = 100, alignment = 64
arrow-cpp> Allocate: size = 100, alignment = 64
arrow-cpp> Free: size = 100, alignment = 64
arrow-cpp> Free: size = 100, alignment = 64
arrow-cpp> max_memory: 200
arrow-cpp> [       OK ] LoggingMemoryPool.Logging (0 ms)
arrow-cpp> [----------] 1 test from LoggingMemoryPool (0 ms total)
arrow-cpp>
arrow-cpp> [----------] 1 test from ProxyMemoryPool
arrow-cpp> [ RUN      ] ProxyMemoryPool.Logging
arrow-cpp> [       OK ] ProxyMemoryPool.Logging (0 ms)
arrow-cpp> [----------] 1 test from ProxyMemoryPool (0 ms total)
arrow-cpp>
arrow-cpp> [----------] 2 tests from Jemalloc
arrow-cpp> [ RUN      ] Jemalloc.SetDirtyPageDecayMillis
arrow-cpp> [       OK ] Jemalloc.SetDirtyPageDecayMillis (1 ms)
arrow-cpp> [ RUN      ] Jemalloc.GetAllocationStats
arrow-cpp> /build/source/cpp/src/arrow/memory_pool_test.cc:243: Failure
arrow-cpp> The difference between allocated - allocated0 and 70000 is 123536, which exceeds 50000, where
arrow-cpp> allocated - allocated0 evaluates to 193536,
arrow-cpp> 70000 evaluates to 70000, and
arrow-cpp> 50000 evaluates to 50000.
arrow-cpp>
arrow-cpp> [  FAILED  ] Jemalloc.GetAllocationStats (0 ms)
arrow-cpp> [----------] 2 tests from Jemalloc (1 ms total)
```
Seems to be something with the jemalloc tests in arrow-cpp?

```
arrow-cpp> [----------] Global test environment tear-down
arrow-cpp> [==========] 181 tests from 18 test suites ran. (16 ms total)
arrow-cpp> [  PASSED  ] 180 tests.
arrow-cpp> [  FAILED  ] 1 test, listed below:
arrow-cpp> [  FAILED  ] Jemalloc.GetAllocationStats
arrow-cpp>
arrow-cpp>  1 FAILED TEST
arrow-cpp> /build/source/cpp/build/src/arrow
```
