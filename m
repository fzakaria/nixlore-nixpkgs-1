From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.132.3 -> 1.133.1
Date: Sun, 25 May 2025 10:03:22 +0000
Message-ID: <409815.c2907732891@nixpkgs.nixlore.dev>
In-Reply-To: <409815@nixpkgs.nixlore.dev>
References: <409815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409815#issuecomment-2907732891
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading from 132.3 -> 133.1
```
Executing npmBuildHook

> immich-web@1.133.1 build
> vite build

▲ [WARNING] Cannot find base config file "./.svelte-kit/tsconfig.json" [tsconfig.json]

    tsconfig.json:16:13:
      16 │   "extends": "./.svelte-kit/tsconfig.json"
         ╵              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

failed to load config from /build/source/web/vite.config.js
error during build:
Error: Could not load the "sharp" module using the linux-x64 runtime
Unsupported CPU: Prebuilt binaries for linux-x64 require v2 microarchitecture
Possible solutions:
- Ensure optional dependencies can be installed:
    npm install --include=optional sharp
- Ensure your package manager supports multi-platform installation:
    See https://sharp.pixelplumbing.com/install#cross-platform
- Add platform-specific dependencies:
    npm install --os=linux --cpu=x64 sharp
- Consult the installation documentation:
    See https://sharp.pixelplumbing.com/install
    at Object.<anonymous> (/build/source/web/node_modules/sharp/lib/sharp.js:121:9)
    at Module._compile (node:internal/modules/cjs/loader:1554:14)
    at Object..js (node:internal/modules/cjs/loader:1706:10)
    at Module.load (node:internal/modules/cjs/loader:1289:32)
    at Function._load (node:internal/modules/cjs/loader:1108:12)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:220:24)
    at Module.require (node:internal/modules/cjs/loader:1311:12)
    at require (node:internal/modules/helpers:136:16)
    at Object.<anonymous> (/build/source/web/node_modules/sharp/lib/constructor.js:10:1)

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.

error: builder for '/nix/store/iic8864h6ima1a980jj7dldrg629da78-immich-web-1.133.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/18vsam012s6d9z0bdvv3fl348mys34r1-immich-1.133.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0gc7xwzwkm66ccafhzy0ir8x2bnazy3f-unit-immich-server.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aj1ghjgmpq7nafa8h1w0y8a32fhdzkb8-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b5k65p22gm3gy22dqdbr0smcvgadbgw5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/my62hx4crgap9df9v1nixqg0nrj13kw0-nixos-system-nixserver0-25.11.git.50cab7f910f7.drv' failed to build
```
```
[nixos@nixserver0:~/nixpkgs]$ cat /proc/cpuinfo
processor	: 0
vendor_id	: AuthenticAMD
cpu family	: 15
model		: 6
model name	: Common KVM processor
stepping	: 1
microcode	: 0x1000065
cpu MHz		: 3699.998
cache size	: 512 KB
physical id	: 0
siblings	: 6
core id		: 0
cpu cores	: 6
apicid		: 0
initial apicid	: 0
fpu		: yes
fpu_exception	: yes
cpuid level	: 13
wp		: yes
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ht syscall nx pdpe1gb lm rep_good nopl cpuid extd_apicid tsc_known_freq pni cx16 x2apic aes hypervisor lahf_lm cmp_legacy 3dnowprefetch vmmcall
bugs		: fxsave_leak sysret_ss_attrs null_seg swapgs_fence spectre_v1 spectre_v2
bogomips	: 7399.99
TLB size	: 1024 4K pages
clflush size	: 64
cache_alignment	: 64
address sizes	: 40 bits physical, 48 bits virtual
```
