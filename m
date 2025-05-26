From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stalwart-mail: malloc errors
Date: Mon, 26 May 2025 15:35:23 +0000
Message-ID: <411146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411146
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

if run with the latest patch #409024 I get memory errors.
I try stalwart more or less the first time, but after an update I get strange stack traces with `rocksdb`

as It always failes  with an error in `malloc_usable_size` I think the changed allocator is the reason.

I change the package to compile without it and I get ride of this error.
(copy pasted into my project and removed that line from #409024 )


### Steps to reproduce

install stalwart on an x86_64 bit  machine with rocksdb, try to start and restart.

### Expected behaviour

not crashing :)

### Screenshots

_No response_

### Relevant log output

```console
#0  0x00007effe58aa1ed malloc_usable_size (libc.so.6 + 0xaa1ed)
                                                  #1  0x00007effe644587b _ZNK7rocksdb5Block22ApproximateMemoryUsageEv (librocksdb.so.9 + 0x84587b)
                                                  #2  0x00007effe64a843a _ZNK7rocksdb15BlockBasedTable19PutDataBlockToCacheINS_11Block_kDataEEENSt9enable_ifIXooeqsrT_15kCacheEntryRoleLNS_14CacheEntryRoleE13ELb1EENS_6StatusEE4typeERKNS_5SliceENS_23FullTypedCacheInterfaceIS4_NS_18BlockCreateContextEXsrS4_15kCacheEntryRoleEPNS_5CacheEEEPNS_13CachableEntryIS4_EEONS_13BlockContentsESL_NS_15CompressionTypeERKNS_17UncompressionDictEPNS_15MemoryAllocatorEPNS_10GetContextE (librocksdb.so.9 + 0x8a843a)
                                                  #3  0x00007effe64a9961 _ZNK7rocksdb15BlockBasedTable28MaybeReadBlockAndLoadToCacheINS_11Block_kDataEEENSt9enable_ifIXooeqsrT_15kCacheEntryRoleLNS_14CacheEntryRoleE13ELb1EENS_6StatusEE4typeEPNS_18FilePrefetchBufferERKNS_11ReadOptionsERKNS_11BlockHandleERKNS_17UncompressionDictEbPNS_13CachableEntryIS4_EEPNS_10GetContextEPNS_23BlockCacheLookupContextEPNS_13BlockContentsEbb (librocksdb.so.9 + 0x8a9961)
                                                  #4  0x00007effe64a9ff4 _ZNK7rocksdb15BlockBasedTable13RetrieveBlockINS_11Block_kDataEEENSt9enable_ifIXooeqsrT_15kCacheEntryRoleLNS_14CacheEntryRoleE13ELb1EENS_6StatusEE4typeEPNS_18FilePrefetchBufferERKNS_11ReadOptionsERKNS_11BlockHandleERKNS_17UncompressionDictEPNS_13CachableEntryIS4_EEPNS_10GetContextEPNS_23BlockCacheLookupContextEbbbb (librocksdb.so.9 + 0x8a9ff4)
                                                  #5  0x00007effe647408b _ZNK7rocksdb15BlockBasedTable20NewDataBlockIteratorINS_13DataBlockIterEEEPT_RKNS_11ReadOptionsERKNS_11BlockHandleES4_NS_9BlockTypeEPNS_10GetContextEPNS_23BlockCacheLookupContextEPNS_18FilePrefetchBufferEbbRNS_6StatusEb.isra.0 (librocksdb.so.9 + 0x87408b)
                                                  #6  0x00007effe6475432 _ZN7rocksdb23BlockBasedTableIterator13InitDataBlockEv (librocksdb.so.9 + 0x875432)
                                                  #7  0x00007effe64770ad _ZN7rocksdb23BlockBasedTableIterator16FindBlockForwardEv (librocksdb.so.9 + 0x8770ad)
                                                  #8  0x00007effe6477aa7 _ZN7rocksdb23BlockBasedTableIterator4NextEv (librocksdb.so.9 + 0x877aa7)
                                                  #9  0x00007effe6477ca3 _ZN7rocksdb23BlockBasedTableIterator16NextAndGetResultEPNS_13IterateResultE (librocksdb.so.9 + 0x877ca3)
                                                  #10 0x00007effe650e8f3 _ZN7rocksdb15MergingIterator16NextAndGetResultEPNS_13IterateResultE (librocksdb.so.9 + 0x90e8f3)
                                                  #11 0x00007effe61ca0d5 _ZN7rocksdb6DBIter4NextEv (librocksdb.so.9 + 0x5ca0d5)
                                                  #12 0x0000555e76ab111d _ZN114_$LT$rocksdb..db_iterator..DBIteratorWithThreadMode$LT$D$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h001699ff4717f0d5E (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0x16ab11d)
                                                  #13 0x0000555e762daf65 _ZN77_$LT$rayon_core..job..HeapJob$LT$BODY$GT$$u20$as$u20$rayon_core..job..Job$GT$7execute17hf8141a379e487fcdE (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0xed4f65)
                                                  #14 0x0000555e75642a55 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17h710f6b59af35e499E (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0x23ca55)
                                                  #15 0x0000555e756a59ad _ZN10rayon_core5scope5scope28_$u7b$$u7b$closure$u7d$$u7d$17haa09ada1ee123c07E (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0x29f9ad)
                                                  #16 0x0000555e76343b45 _ZN83_$LT$rayon_core..job..StackJob$LT$L$C$F$C$R$GT$$u20$as$u20$rayon_core..job..Job$GT$7execute17hd6f581a2ee64147aE (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0xf3db45)
                                                  #17 0x0000555e75642f44 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17h710f6b59af35e499E (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0x23cf44)
                                                  #18 0x0000555e77014484 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h8fb4a5c295cd5c10E (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0x1c0e484)
                                                  #19 0x0000555e77016fd9 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h9f6d4c1b5679eac5E (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0x1c10fd9)
                                                  #20 0x0000555e779f055b _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17hae1868b1dcc0da67E (/nix/store/r4j1pclr44mmhvdlpn9fhc2x7sa9n2sb-stalwart-mail-0.11.8/bin/stalwart-mail + 0x25ea55b)
                                                  #21 0x00007effe5897e63 start_thread (libc.so.6 + 0x97e63)
                                                  #22 0x00007effe591bb94 __clone (libc.so.6 + 0x11bb94)
```

### Additional context

As I'm pretty new to stalwart I'm not sure what else cloud cause it.
But probably a starting point for documentation of the issue.

Does someone know what it means to replace the rust alloc with `rust-jemalloc-sys` instant of default glibc malloc?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`


### Notify maintainers

From pull request
@yuyuyureka 
@oddlama 
@Pandapip1 

From maintainer list
@happysalada 
@onny 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411146
