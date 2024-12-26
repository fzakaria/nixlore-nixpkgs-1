From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 26 Dec 2024 20:04:00 +0000
Message-ID: <367695.c2563066938@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2563066938
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm's standard toolchain is clang + GNU libs including libstdc++. There are a few packages which don't compile with `libc++` without patches
hipblaslt will fail with https://github.com/llvm/llvm-project/issues/98734 - no PR raised to workaround
rocmlir will fail due to a missing const on operator<, PR raised to fix https://github.com/ROCm/rocMLIR/pull/1708

Clashing error is because I added a /llvm link to clr for use by other ROCm packages and ollama also already adds one to its ROCm env internally, can be resolved by dropping the /llvm link from ollama.
