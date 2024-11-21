From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv.hostPlatform.avx2Support not correctly detected
Date: Thu, 21 Nov 2024 06:01:54 +0000
Message-ID: <357766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357766
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

While investigating [lack of AVX support in whisper-cpp](https://github.com/NixOS/nixpkgs/issues/357736), I attempted to set compiler flags based on the `hostPlatform` features, however in every case they were false.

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

```shell
❯ grep -e flags -e model\ name /proc/cpuinfo | head -n 2
model name	: 13th Gen Intel(R) Core(TM) i5-1340P
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc art arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid aperfmperf tsc_known_freq pni pclmulqdq dtes64 monitor ds_cpl vmx smx est tm2 ssse3 sdbg fma cx16 xtpr pdcm sse4_1 sse4_2 x2apic movbe popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm abm 3dnowprefetch cpuid_fault epb ssbd ibrs ibpb stibp ibrs_enhanced tpr_shadow flexpriority ept vpid ept_ad fsgsbase tsc_adjust bmi1 avx2 smep bmi2 erms invpcid rdseed adx smap clflushopt clwb intel_pt sha_ni xsaveopt xsavec xgetbv1 xsaves split_lock_detect user_shstk avx_vnni dtherm ida arat pln pts hwp hwp_notify hwp_act_window hwp_epp hwp_pkg_req hfi vnmi umip pku ospke waitpkg gfni vaes vpclmulqdq rdpid movdiri movdir64b fsrm md_clear serialize arch_lbr ibt flush_l1d arch_capabilities
```


```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`
```

## Expected behavior
I would expect that these options would correctly reflect the CPU features.

-------------
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357766
