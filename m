From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Mon, 22 Apr 2024 14:37:42 +0000
Message-ID: <305876.c2069695576@nixpkgs.nixlore.dev>
In-Reply-To: <305876@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#issuecomment-2069695576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to use `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON`. verified that it adds `libc++abi.a` -- it adds to the start of `libc++.a` where i was appending. works fine for freebsd too (eg: doesn't break the build) `pkgsCross.x86_64-freebsd.libcxx` (with unrelated fix) and `pkgsCross.x86_64-freebsd.llvmPackages_16.libcxx` even though there is no  `libcxxrt.a`.
