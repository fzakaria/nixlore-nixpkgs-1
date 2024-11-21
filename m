From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openai-whisper-cpp: performance regression after upgrade to 24.11
Date: Thu, 21 Nov 2024 05:49:56 +0000
Message-ID: <357736.c2490134310@nixpkgs.nixlore.dev>
In-Reply-To: <357736@nixpkgs.nixlore.dev>
References: <357736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357736#issuecomment-2490134310
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on 1.7.1 amd64, and the [pending 1.7.2 update](https://github.com/NixOS/nixpkgs/pull/357700#issuecomment-2489982922)

I spent some time digging around and can see that `-march native` is used, but for some reason this doesn't pick up on the available simd extensions. We can manually add them to the makefile and the benchmark will then report them but this is hardly ideal.

I looked into manually specifying them based on `hostPlatform` but have hit something rather odd:

```nix
  preConfigure = ''    
    echo linux: ${lib.optionalString stdenv.hostPlatform.isLinux "true"}    
    echo x86_64: ${lib.optionalString stdenv.hostPlatform.isx86_64 "true"}                                              
    echo sse3: ${lib.optionalString stdenv.hostPlatform.sse3Support "true"}    
    echo ssse3: ${lib.optionalString stdenv.hostPlatform.ssse3Support "true"}    
    echo sse4_1: ${lib.optionalString stdenv.hostPlatform.sse4_1Support "true"}    
    echo sse4_2: ${lib.optionalString stdenv.hostPlatform.sse4_2Support "true"}    
    echo sse4_a: ${lib.optionalString stdenv.hostPlatform.sse4_aSupport "true"}    
    echo avx: ${lib.optionalString stdenv.hostPlatform.avxSupport "true"}    
    echo avx2: ${lib.optionalString stdenv.hostPlatform.avx2Support "true"}    
    echo avx512: ${lib.optionalString stdenv.hostPlatform.avx512Support "true"}    
    echo fma: ${lib.optionalString stdenv.hostPlatform.fmaSupport "true"}    
    echo fma4: ${lib.optionalString stdenv.hostPlatform.fma4Support "true"}    
    exit    
'';    
```

```shell
Running phase: configurePhase
linux: true
x86_64: true
sse3:
ssse3:
sse4_1:
sse4_2:
sse4_a:
avx:
avx2:
avx512:
fma:
fma4:
```

They don't seem to be available there either. I'm out of my depth here I think.

```shell
❯ grep -e flags -e model\ name /proc/cpuinfo | head -n 2
model name	: 13th Gen Intel(R) Core(TM) i5-1340P
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc art arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid aperfmperf tsc_known_freq pni pclmulqdq dtes64 monitor ds_cpl vmx smx est tm2 ssse3 sdbg fma cx16 xtpr pdcm sse4_1 sse4_2 x2apic movbe popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm abm 3dnowprefetch cpuid_fault epb ssbd ibrs ibpb stibp ibrs_enhanced tpr_shadow flexpriority ept vpid ept_ad fsgsbase tsc_adjust bmi1 avx2 smep bmi2 erms invpcid rdseed adx smap clflushopt clwb intel_pt sha_ni xsaveopt xsavec xgetbv1 xsaves split_lock_detect user_shstk avx_vnni dtherm ida arat pln pts hwp hwp_notify hwp_act_window hwp_epp hwp_pkg_req hfi vnmi umip pku ospke waitpkg gfni vaes vpclmulqdq rdpid movdiri movdir64b fsrm md_clear serialize arch_lbr ibt flush_l1d arch_capabilities
```
