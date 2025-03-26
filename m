From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Wed, 26 Mar 2025 05:48:24 +0000
Message-ID: <348786.c2753311637@nixpkgs.nixlore.dev>
In-Reply-To: <348786@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#issuecomment-2753311637
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python 3.13.2 still pins to llvm 18, and I think we may just want to skip it.

CPython 3.14 will pin to LLVM 19. Since LLVM is only used for building the JIT compiler (in fact, a header file `jit_stencils.h`), maybe we can separate the building process? For example, when building the header file, use LLVM 18 for CPython 3.13 (or LLVM 19 for CPython 3.14). When building other parts, use the default version.
