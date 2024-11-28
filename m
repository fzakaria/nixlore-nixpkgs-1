From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add `env.NODE_OPTIONS`
Date: Thu, 28 Nov 2024 17:20:16 +0000
Message-ID: <359891.c2506546137@nixpkgs.nixlore.dev>
In-Reply-To: <359891@nixpkgs.nixlore.dev>
References: <359891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359891#issuecomment-2506546137
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on my machine on current `master`.
Without it build fails, with patch from PR builds fine.

A bit more logs of that build failure for future ref:
```text
<--- Last few GCs --->

[685:0x309f720]   244224 ms: Mark-Compact (reduce) 2018.5 (2084.2) -> 2017.6 (2084.5) MB, 4897.69 / 0.00 ms  (average mu = 0.073, current mu = 0.002) allocation failure; scavenge might not succeed
[685:0x309f720]   248145 ms: Mark-Compact (reduce) 2018.7 (2084.5) -> 2017.9 (2084.7) MB, 3912.15 / 0.00 ms  (average mu = 0.041, current mu = 0.002) allocation failure; scavenge might not succeed


<--- JS stacktrace --->

FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----

 1: 0xab5100 node::OOMErrorHandler(char const*, v8::OOMDetails const&) [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
 2: 0xe7cec0 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
 3: 0xe7d2a4 v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
 4: 0x10ac967  [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
 5: 0x10c54d9 v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
 6: 0x109e147 v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/z0ivg3dbal4sk5h0c7p1p>
 7: 0x109ed84 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/z0ivg3dbal4sk5h0c7p1>
 8: 0x107d0e4 v8::internal::Factory::AllocateRaw(int, v8::internal::AllocationType, v8::internal::AllocationAlignment) [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
 9: 0x106c8f4 v8::internal::FactoryBase<v8::internal::Factory>::NewFixedArray(int, v8::internal::AllocationType) [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
10: 0x124db9f  [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
11: 0x125afcc  [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
12: 0x12797c3  [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
13: 0x12f263a v8::internal::JSObject::AddDataElement(v8::internal::Handle<v8::internal::JSObject>, unsigned int, v8::internal::Handle<v8::internal::Object>, v8::internal::PropertyAttributes) [/nix/store/z0ivg3dba>
14: 0x13a093f v8::internal::Object::AddDataProperty(v8::internal::LookupIterator*, v8::internal::Handle<v8::internal::Object>, v8::internal::PropertyAttributes, v8::Maybe<v8::internal::ShouldThrow>, v8::internal:>
15: 0x14f1c38 v8::internal::Runtime::SetObjectProperty(v8::internal::Isolate*, v8::internal::Handle<v8::internal::Object>, v8::internal::Handle<v8::internal::Object>, v8::internal::Handle<v8::internal::Object>, v>
16: 0x14f354b v8::internal::Runtime_SetKeyedProperty(int, unsigned long*, v8::internal::Isolate*) [/nix/store/z0ivg3dbal4sk5h0c7p1pfkxc7ff98ri-nodejs-20.18.0/bin/node]
17: 0x7fffee619ef6
/nix/store/p67ni9h86jfj0lcz9ihr38grph2nmnc9-npm-build-hook/nix-support/setup-hook: line 3:   674 Aborted                 (core dumped) npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuild>

ERROR: `npm build` failed
```
Sometimes it outputs:
`FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory` instead with similar trace.
