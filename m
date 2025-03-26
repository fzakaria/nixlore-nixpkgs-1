From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Wed, 26 Mar 2025 03:21:09 +0000
Message-ID: <392651.c2753141643@nixpkgs.nixlore.dev>
In-Reply-To: <392651@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#issuecomment-2753141643
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a simpler reproduction, just using `llvm-exegesis` from `pkgs.llvmPackages.llvm` (no need to rebuild llvm). Run

```bash
llvm-exegesis -mode latency -opcode-name=ADD64rr -x86-lbr-sample-period 123 -repetition-mode loop
```

On the problematic desktop, it gives

```
---
mode:            latency
key:
  instructions:
    - 'ADD64rr RAX RAX R12'
  config:          ''
  register_initial_values:
    - 'RAX=0x0'
    - 'R12=0x0'
cpu_name:        alderlake
llvm_triple:     x86_64-unknown-linux-gnu
min_instructions: 10000
measurements:
  - { key: latency, value: 0.0001, per_snippet_value: 0.0001, validation_counters: {} }
error:           ''
info:            Repeating a single implicitly serial instruction
assembled_snippet: 415448B8000000000000000049BC000000000000000049B802000000000000004C01E04C01E04983C0FF75F4415CC3
...
```

or hangs. On my laptop (with basically the same nixos configuration) it gives

```
llvm-exegesis error: LBR not supported on this kernel and/or platform
```

without hanging. Seems that a hardware difference determines whether LBR is available or not.
