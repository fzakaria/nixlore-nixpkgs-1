From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Tue, 03 Dec 2024 23:43:26 +0000
Message-ID: <361201.c2515812243@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2515812243
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, my CPU flags include `avx`, so this makes me wonder if this is connected to another issue I saw recently--

I found that on my `i9-13900K` machine with NixOS, Julia was detecting the CPU microarchitecture incorrectly as "goldmont" when it should be Raptor Lake. This seems to be related to the LLVM used to compile Julia. So maybe there is some CPU detection problem going on. You can check this by running `versioninfo()` and looking at the `LLVM:` row, or looking at `Sys.CPU_NAME`. In fact, here are the versions I see currently:

| attr | LLVM |
| ---- | ----- |
| `julia_110` | `LLVM: libLLVM-15.0.7 (ORCJIT, goldmont)` |
| `julia_110-bin` | `LLVM: libLLVM-15.0.7 (ORCJIT, goldmont)` |
| `julia_111` | `LLVM: libLLVM-16.0.6 (ORCJIT, alderlake)` |
| `julia_111-bin` | `LLVM: libLLVM-16.0.6 (ORCJIT, alderlake)` |

Could the microarchitecture be getting baked in by whatever Hydra machine compiled LLVM, and then when my machine downloads that, it confuses the CPU version checks on my machine?

Julia's `Sys.CPU_NAME` field is ultimately derived from here:

https://github.com/JuliaLang/julia/blob/2590e675885b97579a7531c343a546f6f5bbcbe5/src/processor.cpp#L974-L977
