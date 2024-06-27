From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Thu, 27 Jun 2024 15:13:37 +0000
Message-ID: <319008.c2194989562@nixpkgs.nixlore.dev>
In-Reply-To: <319008@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#issuecomment-2194989562
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Current state:
>
>     * [x]  Normal build -> OK for all platforms (except for `x86_64-darwin` because it doesn't have `darwin.apple_sdk.frameworks.MetalPerformanceShaders`)
>
>     * [x]  `cuda` -> OK on both `x86_64-linux` and `aarch64-linux`
>
>     * [ ]  `mkl` -> broken (complains about missing symbols)
```
error: linking with `/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/cc` failed: exit status: 1
  |
  = note: LC_ALL="C" PATH="/nix/store/i53fxmg13isjgrn4p98p0xx31v08pmm9-rustc-1.78.0/lib/rustlib/x86_64-unknown-linux-gnu/bin:/nix/store/qyw7qc22j2ngf9wip8sxagaxb0387gnq-cargo-1.78.0/bin:/nix/store/w2ni23vl4pqa8z8srwc93bilais02hkk-cargo-auditable-0.6.2/bin:/nix/store/2hfzaqv42iwrpk3ya24cnjsklz6f68lw-pkg-config-wrapper-0.29.2/bin:/nix/store/6b1fqdwb3g56j5pazv8zkx9>
  = note: /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/libmistralrs_core-a237a8886069b56a.rlib(mistralrs_core-a237a8886069b56a.mistralrs_core.d0767e084e718ec8-cgu.08.rcgu.o): in function `<candle_core::cpu_backend::CpuStorage as candle_core::backend::BackendStorage>::binary_impl':
          mistralrs_core.d0767e084e718ec8-cgu.08:(.text._ZN93_$LT$candle_core..cpu_backend..CpuStorage$u20$as$u20$candle_core..backend..BackendStorage$GT$11binary_impl17h9d8d7e09a5fcc281E+0x2348): undefined reference to `vsFmin'
          /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: mistralrs_core.d0767e084e718ec8-cgu.08:(.text._ZN93_$LT$candle_core..cpu_backend..CpuStorage$u20$as$u20$candle_core..backend..BackendStorage$GT$11binary_impl17h9d8d7e09a5fcc281E+0x23ea): undefined reference to `vdFmin'
          /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: mistralrs_core.d0767e084e718ec8-cgu.08:(.text._ZN93_$LT$candle_core..cpu_backend..CpuStorage$u20$as$u20$candle_core..backend..BackendStorage$GT$11binary_impl17h9d8d7e09a5fcc281E+0x552c): undefined reference to `vsFmin'
          /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: mistralrs_core.d0767e084e718ec8-cgu.08:(.text._ZN93_$LT$candle_core..cpu_backend..CpuStorage$u20$as$u20$candle_core..backend..BackendStorage$GT$11binary_impl17h9d8d7e09a5fcc281E+0x55e9): undefined reference to `vsFmin'
          /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: mistralrs_core.d0767e084e718ec8-cgu.08:(.text._ZN93_$LT$candle_core..cpu_backend..CpuStorage$u20$as$u20$candle_core..backend..BackendStorage$GT$11binary_impl17h9d8d7e09a5fcc281E+0x56f0): undefined reference to `vdFmin'
          /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: mistralrs_core.d0767e084e718ec8-cgu.08:(.text._ZN93_$LT$candle_core..cpu_backend..CpuStorage$u20$as$u20$candle_core..backend..BackendStorage$GT$11binary_impl17h9d8d7e09a5fcc281E+0x57ad): undefined reference to `vdFmin'
          /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/libmistralrs_core-a237a8886069b56a.rlib(mistralrs_core-a237a8886069b56a.mistralrs_core.d0767e084e718ec8-cgu.08.rcgu.o): in function `<candle_core::cpu_backend::CpuStorage as candle_core::backend::BackendStorage>::binary_impl':
...
```
