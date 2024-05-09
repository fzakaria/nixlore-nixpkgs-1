From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Remove long (18+ months) broken packages
Date: Thu, 09 May 2024 20:32:56 +0000
Message-ID: <310394.c2103375958@nixpkgs.nixlore.dev>
In-Reply-To: <310394@nixpkgs.nixlore.dev>
References: <310394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310394#issuecomment-2103375958
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> candidate for removal: `darwin.libauto` (cannot test on darwin), marked as broken: 4 years ago

I asked a friend to build it, and it fails with the following error.
```
./Large.h:111:80: error: use of undeclared identifier 'allocate_quantum_small_log2'
        static inline usword_t side_data_size() { return align2(sizeof(Large), allocate_quantum_small_log2); }
                                                                               ^
In file included from auto_zone.cpp:33:
In file included from ./Zone.h:39:
./Admin.h:105:64: error: use of undeclared identifier 'allocate_quantum_small_log2'
        inline bool is_small() const { return _quantum_log2 == allocate_quantum_small_log2; }
                                                               ^
In file included from auto_zone.cpp:33:
In file included from ./Zone.h:42:
./Subzone.h:209:64: error: use of undeclared identifier 'allocate_quantum_small_log2'
                                        subzone_base_data_size(allocate_quantum_small_log2) :
                                                               ^
./Subzone.h:267:63: warning: 'OSAtomicAdd32' is deprecated: first deprecated in macOS 10.12 - Use std::atomic_fetch_add_explicit(std::memory_order_relaxed) from <atomic> instead [-Wdeprecated-declarations]
        int32_t add_pending_count(int32_t count)     { return OSAtomicAdd32(count, &_pending_count); }
                                                              ^
/nix/store/c7br4l9dgy35giv0zdj70jw0bnkqgwsc-libSystem-11.0.0/include/libkern/OSAtomicDeprecated.h:147:9: note: 'OSAtomicAdd32' has been explicitly marked deprecated here
int32_t OSAtomicAdd32( int32_t __theAmount, volatile int32_t *__theValue );
        ^
In file included from auto_zone.cpp:33:
In file included from ./Zone.h:42:
./Subzone.h:285:64: error: use of undeclared identifier 'allocate_quantum_small_log2'
        inline bool is_small() const { return _quantum_log2 == allocate_quantum_small_log2; }
                                                               ^
./Subzone.h:318:57: error: use of undeclared identifier 'allocate_quantum_small_log2'
             return is_small() ? subzone_base_data_size(allocate_quantum_small_log2):
                                                        ^
./Subzone.h:339:58: error: use of undeclared identifier 'allocate_quantum_small_log2'
             return is_small() ? subzone_allocation_size(allocate_quantum_small_log2) :
                                                         ^
./Subzone.h:350:59: error: use of undeclared identifier 'allocate_quantum_small_log2'
             return is_small() ? subzone_allocation_limit(allocate_quantum_small_log2) :
                                                          ^
./Subzone.h:371:56: error: use of undeclared identifier 'allocate_quantum_small_log2'
            return is_small() ? quantum_index(address, allocate_quantum_small_log2) :
                                                       ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 warnings and 20 errors generated.
```
