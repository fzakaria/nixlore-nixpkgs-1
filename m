From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 00:01:25 +0000
Message-ID: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cf. e.g. https://hydra.nixos.org/build/240516188/nixlog/1 vs https://hydra.nixos.org/build/76614747/log:

```diff
@@ -1,6 +1,6 @@
--- Detected build CPU vendor - AMD
--- Detected build CPU brand - AMD EPYC 7402P 24-Core Processor
--- Detected build CPU family - 23
--- Detected build CPU model - 49
--- Detected build CPU stepping - 0
--- Detected build CPU features - aes amd apic avx avx2 clfsh cmov cx8 cx16 f16c fma htt lahf misalignsse mmx msr nonstop_tsc pclmuldq pdpe1gb popcnt pse rdrnd rdtscp sha sse2 sse3 sse4a sse4.1 sse4.2 ssse3 x2apic
+-- Detected build CPU vendor - Intel
+-- Detected build CPU brand - Intel(R) Xeon(R) CPU E5-2686 v4 @ 2.30GHz
+-- Detected build CPU family - 6
+-- Detected build CPU model - 79
+-- Detected build CPU stepping - 1
+-- Detected build CPU features - aes apic avx avx2 clfsh cmov cx8 cx16 f16c fma htt intel lahf mmx msr pcid pclmuldq pdpe1gb popcnt pse rdrnd rdtscp sse2 sse3 sse4.1 sse4.2 ssse3 tdt x2apic
```

I think we should build and cache gromacs with x86_64-v3&c and with MPI support on, but we should do so in a deterministic manner

CC @sheepforce @markuskowa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270525
