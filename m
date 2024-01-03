From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Wed, 03 Jan 2024 13:45:17 +0000
Message-ID: <269548.c1875394341@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1875394341
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find!

The `LIBCXX_CXX_ABI` change is probably due to https://github.com/llvm/llvm-project/commit/a80e65e00ada7a9c16acf17a5fd40b4f12ced3a8. Looking at the linked [review][1], the assumption appears to be that Darwin will link against the in-tree libc++abi, but nixpkgs is building and using a “system” one.

[1]: https://reviews.llvm.org/D120727
