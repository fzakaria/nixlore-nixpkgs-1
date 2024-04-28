From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 22:26:48 +0000
Message-ID: <307184.r2027384552@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#pullrequestreview-2027384552
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will now need need to target staging.

to support `cxxabi != null` and all LLVM versions my preference is to use the diff embedded in  https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2080457122 since that is the minimal change. I don't see the value in using both `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY` and `ar` given the extra complexity and the fact that the `ar` script is 4 lines long.

also note that using `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY` prepends libc++abi.a to libc++.a which is the reverse order of what the shared libs do in the linker script. it probably doesn't really matter except if there are objects that in libc++abi and libc++ which contain the same symbol.

nonetheless, some minor comments inline.
