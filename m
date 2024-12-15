From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 15 Dec 2024 19:24:05 +0000
Message-ID: <365057.c2544012602@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2544012602
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to use clang with the GCC runtimes. Is a straightforward expression available here which would be of the form `f stdenv` where it would return true if compiler-rt was in use and false if gcc was in use? This question is independent of whether the llvm toolchain is in use, because you can use a clang compiler with the gcc standard libraries, and there are cases where it is useful to be able to detect this situation.

Today for instance `clangStdenv.hostPlatform.useLLVM` returns false; would the equivalent in the new world be `clangStdenv.hostPlatform.toolchain == "gcc"`, and is that weird?
