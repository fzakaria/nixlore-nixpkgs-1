From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 26 Dec 2024 19:06:12 +0000
Message-ID: <367695.c2563033522@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2563033522
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a separate HIP compiler working and successfully compiled `rocsparse` (because it's the quickest one to build :sweat_smile:). Currently, this compiler still uses the GCC toolchains (e.g. glibc and libstdc++). Ideally I want it to use the LLVM toolchains (llvm-libc, compiler-rt, and libc++) so it's fully self-contained and eliminates the chance of clashing with whatever `stdenv` derivations choose to use, so I'm working on that. This should hopefully resolve the `llama-cpp` clashing error @alapshin mentioned.
