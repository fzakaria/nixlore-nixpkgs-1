From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Tue, 23 Apr 2024 08:17:19 +0000
Message-ID: <305876.c2071700195@nixpkgs.nixlore.dev>
In-Reply-To: <305876@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#issuecomment-2071700195
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. moved back to the ar MRI script as that is supported from LLVM12+, made freebsd work if libcxxrt.a exists (currently it doesn't exist but tested with https://github.com/NixOS/nixpkgs/pull/306238). when https://github.com/NixOS/nixpkgs/pull/306027 merges will need to resolve the merge conflict.

unfortunately, the MRI script is kind of gross but can't just do `$AR -qL libc++.a libc++abi.a` because `ar` doesn't support the `-L` flag in older LLVMs (at least 12)  (-L allows merging archives).


aarch64-linux tests.cc-wrapper fails due to bug https://github.com/NixOS/nixpkgs/issues/285016
