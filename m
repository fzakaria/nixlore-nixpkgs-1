From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny: 3.1.0 -> 3.2.0
Date: Thu, 16 Nov 2023 16:45:30 +0000
Message-ID: <267754.c1814829936@nixpkgs.nixlore.dev>
In-Reply-To: <267754@nixpkgs.nixlore.dev>
References: <267754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267754#issuecomment-1814829936
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, forgot about that. However, now I'm getting this error:
```
cinny> Executing npmBuildHook
cinny> > cinny@3.2.0 build
cinny> > vite build
cinny> vite v4.3.9 building for production...
cinny> [plugin:vite:resolve] Module "crypto" has been externalized for browser compatibility, imported by "/build/source/node_modules/@matrix-org/olm/olm.js". See http://vitejs.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
cinny> [plugin:vite:resolve] Module "path" has been externalized for browser compatibility, imported by "/build/source/node_modules/@matrix-org/olm/olm.js". See http://vitejs.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
cinny> [plugin:vite:resolve] Module "fs" has been externalized for browser compatibility, imported by "/build/source/node_modules/@matrix-org/olm/olm.js". See http://vitejs.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
cinny> [plugin:vite:resolve] Module "crypto" has been externalized for browser compatibility, imported by "/build/source/node_modules/matrix-js-sdk/lib/crypto/crypto.js". See http://vitejs.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
cinny> [plugin:vite:resolve] Module "util" has been externalized for browser compatibility, imported by "/build/source/node_modules/matrix-js-sdk/lib/crypto/crypto.js". See http://vitejs.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
cinny> node_modules/react-error-boundary/dist/react-error-boundary.esm.js (1:0) Module level directives cause errors when bundled, "use client" in "node_modules/react-error-boundary/dist/react-error-boundary.esm.js" was ignored.
cinny> node_modules/pdfjs-dist/build/pdf.js (1980:23) Use of eval in "node_modules/pdfjs-dist/build/pdf.js" is strongly discouraged as it poses security risks and may cause issues with minification.
cinny> ✓ 1832 modules transformed.
cinny> <--- Last few GCs --->
cinny> [1142:0x2e4c800]    21407 ms: Mark-sweep 2031.4 (2090.1) -> 2031.1 (2090.1) MB, 483.1 / 0.0 ms  (average mu = 0.286, current mu = 0.161) allocation failure; scavenge might not succeed
cinny> [1142:0x2e4c800]    22481 ms: Mark-sweep 2038.9 (2090.1) -> 2038.6 (2122.1) MB, 1024.0 / 0.0 ms  (average mu = 0.166, current mu = 0.046) allocation failure; scavenge might not succeed
cinny> <--- JS stacktrace --->
cinny> FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
cinny>  1: 0xab4728 node::Abort() [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  2: 0x9a4839  [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  3: 0xcc23e0 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, bool) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  4: 0xcc27ab v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, bool) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  5: 0xea6cc5  [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  6: 0xebb109 v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  7: 0xe9789a v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  8: 0xe98c44 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny>  9: 0xe7855b v8::internal::Factory::AllocateRaw(int, v8::internal::AllocationType, v8::internal::AllocationAlignment) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny> 10: 0xe70f54 v8::internal::FactoryBase<v8::internal::Factory>::NewRawOneByteString(int, v8::internal::AllocationType) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny> 11: 0xe7b70d v8::internal::Factory::NewStringFromUtf8(v8::base::Vector<char const> const&, v8::internal::AllocationType) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny> 12: 0xcd4132 v8::String::NewFromUtf8(v8::Isolate*, char const*, v8::NewStringType, int) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny> 13: 0xbbef2f node::StringBytes::Encode(v8::Isolate*, char const*, unsigned long, node::encoding, v8::Local<v8::Value>*) [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny> 14: 0xa85d6f  [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny> 15: 0x163166f  [/nix/store/5l687mklyr9rhhbvvpvi93zv0zbbi4vg-nodejs-18.18.2/bin/node]
cinny> /nix/store/mz369dli2v5pnrqwvcx48iw0axsv973x-npm-build-hook/nix-support/setup-hook: line 3:  1127 Aborted                 (core dumped) npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
cinny> ERROR: `npm build` failed
cinny> Here are a few things you can try, depending on the error:
cinny> 1. Make sure your build script (build) exists
cinny>   If there is none, set `dontNpmBuild = true`.
cinny> 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
cinny>   See https://github.com/webpack/webpack/issues/14532 for more information.
error: builder for '/nix/store/p2290aqrzlxrxl72f7gpn7d0p8h23k41-cinny-3.2.0.drv' failed with exit code 1;
```
